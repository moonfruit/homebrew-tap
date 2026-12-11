class Browse < Formula
  desc "Connect MCP clients to your browser"
  homepage "https://github.com/anomalyco/browse"
  url "https://github.com/anomalyco/browse/archive/refs/tags/v0.4.0.tar.gz"
  sha256 "5f30f9a6f098faddb80eb48f0cf973540d0dadc2a8af309060abd15d6b8b84aa"
  license "MIT"

  bottle do
    root_url "https://ghcr.io/v2/moonfruit/bottle"
    manifest_sha256 "2a34b8314660cefbbc8bfad57c0c593252465ddbc2b79b8d5e5cd09c2e7a8100"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "5ed570a9878abfb442198ca7ead716c1653b598639a6da602a6416cdc995f6d3"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "7120e80eb19dee36c938d98a8f1597d6d08938693252a157428f6f4bc1f93004"
    sha256 cellar: :any,                 arm64_linux:       "753696a14b9f4a8ecc4aeb3a1e24ea86266f3c6b147ef4eaf3b826aa73560e0a"
    sha256 cellar: :any,                 x86_64_linux:      "983f54447d67c238c67179e1c61ea9c35e6ed86a086be1d3feda73e09823ddd3"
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
@@ -13,11 +13,14 @@
 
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
@@ -111,6 +114,7 @@
     /// The install method, as status and the relay's `autoUpdate` name it.
     pub fn name(&self) -> &'static str {
         match self {
+            Install::Homebrew(_) => "homebrew",
             Install::Binary(_) => "binary",
             Install::Global(global) => global.manager.name(),
             Install::Runner(runner) => runner.name(),
@@ -124,6 +128,7 @@
     /// volta read as that; their npm command would install a second copy with npm.
     pub fn compatible_name(&self) -> &'static str {
         match self {
+            Install::Homebrew(_) => "other",
             Install::Global(Global { manager: Manager::Npm { .. }, .. }) => "npm",
             Install::Binary(_) | Install::Global(_) => "binary",
             Install::Runner(_) => "npx",
@@ -139,6 +144,7 @@
     /// The executable a relay of this install starts from now: a package update may have replaced the platform package.
     pub fn executable(&self) -> Option<PathBuf> {
         match self {
+            Install::Homebrew(entry) => Some(PathBuf::from(entry)),
             Install::Binary(binary) => Some(binary.clone()),
             Install::Global(global) => global.binary(),
             _ => None,
@@ -150,6 +156,7 @@
     pub fn update_command(&self, version: &str, exe: &Path) -> String {
         let tag = dist_tag(version);
         match self {
+            Install::Homebrew(_) => BREW_UPGRADE.into(),
             Install::Binary(_) => "browse update".into(),
             Install::Global(global) => global.manager.words(tag),
             Install::Runner(runner) => format!("{} install", runner.run(tag)),
@@ -541,6 +548,9 @@
 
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
@@ -253,6 +253,10 @@
 fn place(flags: &Flags) -> anyhow::Result<PathBuf> {
     let exe = relay::current_exe()?;
     match method::install() {
+        Install::Homebrew(entry) => {
+            println!("✓ Using Homebrew’s browse ({entry}).");
+            Ok(entry.into())
+        }
         Install::Binary(binary) => {
             self_updating(&binary, flags);
             Ok(binary)
@@ -521,7 +525,7 @@
     }
     let install = method::install();
     let binary = bin_root().join(method::EXECUTABLE);
-    if binary.is_file() && (matches!(install, Install::Binary(_)) || is_browse(&binary)) {
+    if !matches!(install, Install::Homebrew(_)) && binary.is_file() && (matches!(install, Install::Binary(_)) || is_browse(&binary)) {
         let removed = if cfg!(windows) {
             std::fs::rename(&binary, std::env::temp_dir().join(format!("browse-{}.exe", session::random_u64() as u32)))
         } else {
@@ -535,7 +539,7 @@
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
@@ -169,7 +169,7 @@
             Install::Runner(Runner::PnpmDlx) => Kind::PnpmDlx,
             Install::Runner(Runner::YarnDlx) => Kind::YarnDlx,
             Install::Checkout => Kind::Checkout,
-            Install::Other => Kind::Other,
+            Install::Homebrew(_) | Install::Other => Kind::Other,
         }
     }
 
@@ -628,6 +628,11 @@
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
@@ -636,7 +641,6 @@
         }
         return Ok(());
     }
-    let install = install();
     let binary = match &install {
         Install::Global(global) => return package_command_update(&install, global, check_only),
         Install::Runner(runner) => {
@@ -658,7 +662,7 @@
             return Ok(());
         }
         Install::Binary(binary) => Some(binary.clone()),
-        Install::Checkout => None,
+        Install::Homebrew(_) | Install::Checkout => None,
     };
     let checked = check(&install)?;
     // A manual check that reached the service clears a stale `failed` from the background loop, as the package manager
@@ -720,7 +724,7 @@
 pub fn status_json() -> Value {
     let state = state();
     let install = install();
-    let stored = stored_mode();
+    let stored = if matches!(install, Install::Homebrew(_)) { Mode::Off } else { stored_mode() };
     let exe = crate::relay::current_exe().unwrap_or_else(|_| "browse".into());
     // The command that runs this install's CLI in a terminal (cli/src/paths.ts `cliPrefix`).
     let cli = match &install {
@@ -738,6 +742,9 @@
         "version": VERSION,
         "channel": channel(),
     });
+    if matches!(install, Install::Homebrew(_)) {
+        return status;
+    }
     if override_mode().is_some() {
         let by = if std::env::var_os("OPENCODE_BROWSER_AUTO_UPDATE").is_some() { "OPENCODE_BROWSER_AUTO_UPDATE" } else { "OPENCODE_BROWSER_UPDATE_CHECK" };
         status["overriddenBy"] = json!(by);
@@ -781,6 +788,7 @@
             line.push_str(&format!("; for automatic updates run `{} install` or `{}`", runner.run(tag), runner.global_words(tag)));
             return line;
         }
+        Install::Homebrew(_) => return format!("managed by Homebrew (`{}`)", crate::method::BREW_UPGRADE),
         Install::Checkout => return "a build from a checkout; it doesn't update itself".into(),
         Install::Other => {
             let exe = crate::relay::current_exe().unwrap_or_else(|_| "browse".into());
@@ -836,7 +844,7 @@
     }
 
     fn new(install: Install, idle: Arc<dyn Fn() -> bool + Send + Sync>) -> Option<(Updater, Worker)> {
-        if install == Install::Checkout {
+        if matches!(install, Install::Homebrew(_) | Install::Checkout) {
             return None;
         }
         // An install whose executable can't be found still checks in; it just doesn't install or restart.
