class Browse < Formula
  desc "Connect MCP clients to your browser"
  homepage "https://github.com/anomalyco/browse"
  url "https://github.com/anomalyco/browse/archive/refs/tags/v0.5.2.tar.gz"
  sha256 "af07fc5734d4dcbecbb3cd2236af97d84fff000242a29dbb59a6fe234859913d"
  license "MIT"

  bottle do
    root_url "https://ghcr.io/v2/moonfruit/bottle"
    manifest_sha256 "75e6baabd79aca2ab3607a5e4527a270edfdd39b385aa93113d89be590896a3b"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "712ea38f5543171617a0b8eab76755f8022074f9aa4d60f4c6fca3e4e5ebd468"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "8e55c4ea3b52496f7c4ee5dd3e4097c421e15b527863d73ce5941670ba35cef9"
    sha256 cellar: :any,                 arm64_linux:       "a2af34f560376fdc71f28c8fe3339b64dac5b69a76f30b184acba6eb12a781e5"
    sha256 cellar: :any,                 x86_64_linux:      "37a6c50261249c08d793a9fa283bd5b9973a6b3545fd534e1f820016ef0d66da"
  end

  depends_on "rust" => :build

  # Register the stable opt path with MCP clients and leave updates to Homebrew.
  patch :DATA

  def fetch
    system "cargo", "fetch", *std_cargo_fetch_args, "--manifest-path", "rust/Cargo.toml"
  end

  def install
    ENV["BROWSE_HOMEBREW_ENTRY"] = opt_bin/"browse"
    system "cargo", "install", *std_cargo_args(path: "rust/crates/browse")
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/browse --version").strip
    assert_match "brew upgrade moonfruit/tap/browse", shell_output("#{bin}/browse update")

    # Both setup and teardown discover agent configs through environment overrides.
    ENV.replace("HOME" => testpath.to_s, "PATH" => ENV.fetch("PATH"),
                "OPENCODE_BROWSER_HOME" => (testpath/"browse-home").to_s, "OPENCODE_BROWSER_PORT" => free_port.to_s)
    begin
      system bin/"browse", "install", "--agent", "codex", "--no-open", "--no-wait"
      assert_includes (testpath/".codex/config.toml").read, (opt_bin/"browse").to_s
      refute_path_exists testpath/"browse-home/bin/browse"
    ensure
      system bin/"browse", "uninstall"
    end
  end
end

__END__
--- a/rust/crates/browse/src/method.rs
+++ b/rust/crates/browse/src/method.rs
@@ -14,11 +14,14 @@
 
 use serde_json::Value;
 
+pub const BREW_UPGRADE: &str = "brew upgrade moonfruit/tap/browse";
+
 pub const PACKAGE: &str = "@opencode/browse";
 pub const EXECUTABLE: &str = if cfg!(windows) { "browse.exe" } else { "browse" };
 
 #[derive(Clone, Debug, PartialEq, Eq)]
 pub enum Install {
+    Homebrew(&'static str),
     Binary(PathBuf),
     Global(Global),
     Runner(Runner),
@@ -120,6 +123,7 @@
     /// The install method, as status and the relay's `autoUpdate` name it.
     pub fn name(&self) -> &'static str {
         match self {
+            Install::Homebrew(_) => "homebrew",
             Install::Binary(_) => "binary",
             Install::Global(global) => global.manager.name(),
             Install::Runner(runner) => runner.name(),
@@ -135,6 +139,7 @@
     /// so they read as `other` (while `method` and `updateCommand` name pacman and its AUR helper command).
     pub fn compatible_name(&self) -> &'static str {
         match self {
+            Install::Homebrew(_) => "other",
             Install::Global(Global { manager: Manager::Npm { .. }, .. }) => "npm",
             Install::Binary(_) | Install::Global(_) => "binary",
             Install::Runner(_) => "npx",
@@ -150,6 +155,7 @@
     /// The executable a relay of this install starts from now: a package update may have replaced the platform package.
     pub fn executable(&self) -> Option<PathBuf> {
         match self {
+            Install::Homebrew(entry) => Some(PathBuf::from(entry)),
             Install::Binary(binary) => Some(binary.clone()),
             Install::Global(global) => global.binary(),
             _ => None,
@@ -161,6 +167,7 @@
     pub fn update_command(&self, version: &str, exe: &Path) -> String {
         let tag = dist_tag(version);
         match self {
+            Install::Homebrew(_) => BREW_UPGRADE.into(),
             Install::Binary(_) => "browse update".into(),
             Install::Global(global) => global.manager.words(tag),
             Install::Runner(runner) => format!("{} install", runner.run(tag)),
@@ -645,6 +652,9 @@
 
 /// This process's install.
 pub fn install() -> Install {
+    if let Some(entry) = option_env!("BROWSE_HOMEBREW_ENTRY") {
+        return Install::Homebrew(entry);
+    }
     let Ok(exe) = crate::relay::current_exe() else { return Install::Other };
     detect(&exe, &Launcher::from_env(), &crate::relay_api::bin_root().join(EXECUTABLE))
 }
--- a/rust/crates/browse/src/install.rs
+++ b/rust/crates/browse/src/install.rs
@@ -270,5 +270,9 @@
 fn place_install(install: Install, exe: PathBuf, copy: &Path, flags: &Flags) -> anyhow::Result<PathBuf> {
     match install {
+        Install::Homebrew(entry) => {
+            println!("✓ Using Homebrew’s browse ({entry}).");
+            Ok(entry.into())
+        }
         Install::Binary(binary) => {
             self_updating(&binary, flags);
             Ok(binary)
@@ -555,7 +559,7 @@
     }
     let install = method::install();
     let binary = bin_root().join(method::EXECUTABLE);
-    if binary.is_file() && (matches!(install, Install::Binary(_)) || is_browse(&binary)) {
+    if !matches!(install, Install::Homebrew(_)) && binary.is_file() && (matches!(install, Install::Binary(_)) || is_browse(&binary)) {
         let removed = if cfg!(windows) {
             std::fs::rename(&binary, std::env::temp_dir().join(format!("browse-{}.exe", session::random_u64() as u32)))
         } else {
@@ -569,7 +573,7 @@
             }
         }
     }
-    if let Some(file) = setup::remove_from_path(&bin_root()) {
+    if !matches!(install, Install::Homebrew(_)) && let Some(file) = setup::remove_from_path(&bin_root()) {
         println!("✓ Took {} off your PATH ({file})", tilde(&bin_root()));
     }
     for dir in relay_api::browse_files() {
--- a/rust/crates/browse/src/update.rs
+++ b/rust/crates/browse/src/update.rs
@@ -172,7 +172,7 @@
             Install::Runner(Runner::YarnDlx) => Kind::YarnDlx,
             Install::Pacman(_) => Kind::Pacman,
             Install::Checkout => Kind::Checkout,
-            Install::Other => Kind::Other,
+            Install::Homebrew(_) | Install::Other => Kind::Other,
         }
     }
 
@@ -630,6 +630,11 @@
 /// `browse update [--check] [--mode <on|notify|off>]`.
 pub fn command(args: &[String]) -> anyhow::Result<()> {
     let Options { check_only, mode } = parse(args)?;
+    let install = install();
+    if matches!(install, Install::Homebrew(_)) {
+        println!("Homebrew manages browse. Run `{}`.", crate::method::BREW_UPGRADE);
+        return Ok(());
+    }
     if let Some(mode) = mode {
         set_mode(mode)?;
         println!("Automatic updates: {}", describe_mode(mode));
@@ -638,7 +643,6 @@
         }
         return Ok(());
     }
-    let install = install();
     let binary = match &install {
         Install::Global(global) => return package_command_update(&install, global, check_only),
         Install::Runner(runner) => {
@@ -681,7 +685,7 @@
             return Ok(());
         }
         Install::Binary(binary) => Some(binary.clone()),
-        Install::Checkout => None,
+        Install::Homebrew(_) | Install::Checkout => None,
     };
     let checked = check(&install)?;
     // A manual check that reached the service clears a stale `failed` from the background loop, as the package manager
@@ -744,7 +748,7 @@
 pub fn status_json() -> Value {
     let state = state();
     let install = install();
-    let stored = stored_mode();
+    let stored = if matches!(install, Install::Homebrew(_)) { Mode::Off } else { stored_mode() };
     let exe = crate::relay::current_exe().unwrap_or_else(|_| "browse".into());
     // The command that runs this install's CLI in a terminal (cli/src/paths.ts `cliPrefix`).
     let cli = match &install {
@@ -762,6 +766,9 @@
         "version": VERSION,
         "channel": channel(),
     });
+    if matches!(install, Install::Homebrew(_)) {
+        return status;
+    }
     if override_mode().is_some() {
         let by = if std::env::var_os("OPENCODE_BROWSER_AUTO_UPDATE").is_some() { "OPENCODE_BROWSER_AUTO_UPDATE" } else { "OPENCODE_BROWSER_UPDATE_CHECK" };
         status["overriddenBy"] = json!(by);
@@ -818,6 +825,7 @@
             line.push_str(&format!("; update with your AUR helper (`yay -Syu {}` or `paru -Syu {}`)", pacman.package, pacman.package));
             return line;
         }
+        Install::Homebrew(_) => return format!("managed by Homebrew (`{}`)", crate::method::BREW_UPGRADE),
         Install::Checkout => return "a build from a checkout; it doesn't update itself".into(),
         Install::Other => {
             return format!("not installed in a way that updates; {}", switch_hint(exe));
@@ -872,7 +880,7 @@
     }
 
     fn new(install: Install, idle: Arc<dyn Fn() -> bool + Send + Sync>) -> Option<(Updater, Worker)> {
-        if install == Install::Checkout {
+        if matches!(install, Install::Homebrew(_) | Install::Checkout) {
             return None;
         }
         // An install whose executable can't be found still checks in; it just doesn't install or restart.
