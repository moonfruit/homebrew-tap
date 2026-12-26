class T3codeFrontend < Formula
  desc "Custom T3 Code frontend with per-reply model IDs and compact account labels"
  homepage "https://github.com/pingdotgg/t3code"
  url "https://github.com/pingdotgg/t3code/archive/refs/tags/v0.1.18.tar.gz"
  sha256 "45d356f07dbad7db6ab1e25adcba296fa3895f819643e7ef7a8f619396209a90"
  license "MIT"

  livecheck do
    url :stable
    regex(/^v(\d+\.\d+\.\d+)$/i)
  end

  bottle do
    root_url "https://ghcr.io/v2/moonfruit/bottle"
    manifest_sha256 "d234d19c452b255a06843f663763e3fc3b044859a0ab94834a807eaf279b7ec7"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "136b02484828c94a6b02e3c9cf27ae81f11e5c2aa81ed7414cf0f9f35337666c"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "72f1f9781804bc55896e93fee3bd07998c07d1b68168fd396f0b492f704e3f72"
    sha256 cellar: :any,                 arm64_linux:       "c2c5a6ca2ed1351aa42ea86735d75200eda5017743899403b13e7895348b72e1"
    sha256 cellar: :any,                 x86_64_linux:      "3b2fd9bb4ac68514965e9fbf0bf716eb1234d3333ce690a2275061400851c9ac"
  end

  depends_on "node" => :build
  depends_on "pnpm" => :build

  # Show account labels only for multiple accounts on this provider, and report
  # the executing model beside a reply when it differs from the requested model.
  patch :DATA

  deny_network_access!

  def fetch
    system "pnpm", "with", "current", "--filter", "@t3tools/web...", "--filter", "@t3tools/monorepo",
                   "install", "--frozen-lockfile", "--ignore-scripts"
  end

  def install
    ENV["APP_VERSION"] = version.to_s
    ENV["T3CODE_WEB_SOURCEMAP"] = "0"
    system "pnpm", "with", "current", "--dir", "apps/web", "run", "build"
    # Store a standalone frontend in the bottle. Only the destination machine
    # knows which assets it can share with its installed desktop app.
    pkgshare.install Dir["apps/web/dist/*"]

    # The desktop app pins the real path. Swap complete directories on upgrade.
    (buildpath/"exchange.c").write <<~C
      #define _GNU_SOURCE
      #include <stdio.h>
      #include <fcntl.h>

      int main(int argc, char **argv) {
        if (argc != 3) return 2;
      #ifdef __APPLE__
        int result = renamex_np(argv[1], argv[2], RENAME_SWAP);
      #else
        int result = renameat2(AT_FDCWD, argv[1], AT_FDCWD, argv[2], RENAME_EXCHANGE);
      #endif
        if (result) perror("exchanging frontend directories");
        return result != 0;
      }
    C
    libexec.mkpath
    system ENV.cc, "exchange.c", "-o", libexec/"exchange"

    (libexec/"post-install").write <<~SH
      #!/usr/bin/env bash
      set -euo pipefail
      src=$1
      dest=$2
      swap=${0%/*}/exchange
      [[ -s "$src/index.html" && -d "$src/assets" ]] || exit 1
      if [[ -L "$dest" || ( -e "$dest" && ! -f "$dest/.t3code-frontend" ) ]]; then
        echo "Refusing to replace unmanaged path: $dest" >&2
        exit 1
      fi

      work=$(mktemp -d "$dest.tmp.XXXXXX")
      trap 'rm -rf "$work"' EXIT
      if [[ $OSTYPE == darwin* ]]; then
        # Optimize the keg too, so it doesn't keep a second full copy of the assets.
        if /usr/bin/ditto --noclone --hfsCompression "$src" "$work/optimized"; then
          for app in "/Applications/T3 Code"{," (Beta)"," (Nightly)"}.app; do
            for asset in "$app"/Contents/Resources/app.asar.unpacked/apps/server/dist/client/assets/*; do
              rel=assets/${asset##*/}
              [[ -f "$asset" && ! -L "$asset" && -f "$src/$rel" ]] || continue
              if cmp -s "$asset" "$src/$rel" && /bin/cp -c "$asset" "$work/clone"; then
                mv -f "$work/clone" "$work/optimized/$rel"
              fi
            done
          done
          if diff -qr "$src" "$work/optimized" >/dev/null; then
            "$swap" "$work/optimized" "$src" || echo "Keeping unoptimized assets" >&2
          fi
        fi
        /bin/cp -cR "$src" "$work/next"
        touch "$work/next/index.html"
      else
        mkdir "$work/next"
        cp -Rl "$src/." "$work/next/" 2>/dev/null || cp -R "$src/." "$work/next/"
      fi

      diff -qr "$src" "$work/next"
      touch "$work/next/.t3code-frontend"
      if [[ -d "$dest" ]]; then
        "$swap" "$work/next" "$dest"
      else
        mv "$work/next" "$dest"
      fi
    SH
    chmod 0755, libexec/"post-install"
  end

  post_install_steps do
    run "post-install", args: ["{{pkgshare}}", "{{var}}/t3code-frontend"], base: :libexec
  end

  def caveats
    <<~EOS
      In T3 Code #{version}, choose View > Use Custom Frontend and select:
        #{var}/#{name}
      Select this folder once, even if you previously used the share folder.
      Keep this frontend in sync with the desktop app.

      Before uninstalling, choose View > Restore Bundled Frontend in T3 Code.
      Then run these commands to remove the formula and its generated folder.

        brew uninstall #{name} &&
          test -f "#{var}/#{name}/.t3code-frontend" &&
          rm -rf "#{var}/#{name}"
    EOS
  end

  test do
    index = (pkgshare/"index.html").read
    assets = index.scan(%r{(?:src|href)="/(assets/[^"]+)"}).flatten
    refute_empty assets
    assets.each { |asset| assert_path_exists pkgshare/asset }
    assert_path_exists pkgshare/"third-party-licenses.json"
    assert (pkgshare/"assets").glob("*.js").any? { |js| js.read.match?(/["']data-executed-model["']/) }

    # Exercise both first install and replacement without a desktop app.
    source = testpath/"fixture"
    target = testpath/"frontend"
    (source/"assets").mkpath
    (source/"index.html").write "first"
    (source/"assets/old.js").write "outdated"
    system libexec/"post-install", source, target
    assert_equal "first", (target/"index.html").read
    refute_predicate target, :symlink?

    upgraded = testpath/"upgrade"
    (upgraded/"assets").mkpath
    (upgraded/"index.html").write "second"
    system libexec/"post-install", upgraded, target
    assert_equal "second", (target/"index.html").read
    refute_path_exists target/"assets/old.js"
  end
end

__END__
--- a/apps/web/src/components/chat/ThreadDetailsUsage.logic.ts
+++ b/apps/web/src/components/chat/ThreadDetailsUsage.logic.ts
@@ -57,19 +57,30 @@
   sources: UsageLimitSourceSnapshots,
 ) {
   if (providerInstanceId === null) return [];
-  return sources.flatMap((source) =>
+  const accounts = sources.flatMap((source) =>
     source.kind === "http"
       ? (source.quotaAccounts ?? []).flatMap((account) =>
-          account.providerInstanceId === providerInstanceId
-            ? account.windows.map((window) => ({
-                key: JSON.stringify([source.id, account.id, window.id]),
-                accountLabel: account.label,
-                window,
-              }))
+          account.providerInstanceId === providerInstanceId && account.windows.length > 0
+            ? [{ sourceId: source.id, account }]
             : [],
         )
       : [],
   );
+  return accounts.flatMap(({ sourceId, account }, index) => {
+    const duplicate = accounts.some(
+      (other) => other.account !== account && other.account.label === account.label,
+    );
+    const name = account.label.replaceAll("\u200b", "").trim() || account.id;
+    // Group by the original label even when hidden. Keep identically named accounts separate.
+    const accountLabel = duplicate ? JSON.stringify([sourceId, account.id]) : account.label;
+    const displayLabel = duplicate ? `${name} (${index + 1})` : name;
+    return account.windows.map((window) => ({
+      key: JSON.stringify([sourceId, account.id, window.id]),
+      accountLabel,
+      displayLabel: accounts.length > 1 ? displayLabel : undefined,
+      window,
+    }));
+  });
 }
 
 export function nextPoolReset(window: LimitPoolWindow, now: number) {
--- a/apps/web/src/components/chat/ThreadDetailsUsage.tsx
+++ b/apps/web/src/components/chat/ThreadDetailsUsage.tsx
@@ -119,6 +119,7 @@
       key: `${window.kind}:${window.id}`,
       window,
       accountLabel: undefined,
+      displayLabel: undefined,
       driver: "members" in window ? window.members[0]?.account.driver : provider?.driver,
     })),
     ...quotas.map((quota) => ({ ...quota, driver: provider?.driver })),
@@ -188,7 +189,7 @@
           />
         ) : null}
         {groups.map(({ key, group, limits, weeklyLimits }) => {
-          const { driver, accountLabel, window: first } = group[0];
+          const { driver, displayLabel: accountLabel, window: first } = group[0];
           const pool = "members" in first ? first : null;
           const label =
             (driver === provider?.driver && !pool && provider?.displayName?.trim()) ||
--- a/apps/web/src/components/chat/TimelineAssistantRows.tsx
+++ b/apps/web/src/components/chat/TimelineAssistantRows.tsx
@@ -256,6 +256,32 @@
   );
 }
 
+function AssistantExecutedModel({
+  projectedItem,
+}: {
+  readonly projectedItem: NonNullable<Extract<TimelineRow, { kind: "message" }>["projectedItem"]>;
+}) {
+  const ctx = use(TimelineRowCtx);
+  const { run, providerTurn } = useV2ItemSupport({
+    environmentId: ctx.activeThreadEnvironmentId,
+    sourceThreadId: projectedItem.sourceThreadId,
+    sourceItemId: projectedItem.sourceItemId,
+  });
+  const requested = run?.modelSelection.model;
+  const reported = providerTurn?.model;
+  if (!requested || !reported || reported === requested || reported === "<synthetic>") return null;
+
+  return (
+    <span
+      data-executed-model=""
+      className="min-w-0 truncate font-mono text-xs text-muted-foreground"
+      title={`${requested} → ${reported}`}
+    >
+      {reported}
+    </span>
+  );
+}
+
 function AssistantMessageMeta({
   className,
   projectedItem,
@@ -301,9 +327,12 @@
       {!copyStreaming && message.text?.trim() && (
         <ReadAloudButton id={`${ctx.routeThreadKey}:${message.id}`} text={message.text} />
       )}
+      {!message.streaming && projectedItem?.item.type === "assistant_message" ? (
+        <AssistantExecutedModel projectedItem={projectedItem} />
+      ) : null}
       {!message.streaming && (
         <SharedTooltipTrigger
-          render={<p className="text-muted-foreground text-xs tabular-nums" />}
+          render={<p className="shrink-0 text-muted-foreground text-xs tabular-nums" />}
           label={formatChatTimestampTooltip(message.updatedAt, ctx.timestampFormat, m)}
         >
           {formatDayAwareTimestamp(message.updatedAt, ctx.timestampFormat, undefined, undefined, m)}
