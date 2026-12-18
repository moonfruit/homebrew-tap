class BtopGlob < Formula
  desc "Resource monitor. C++ version and continuation of bashtop and bpytop"
  homepage "https://github.com/aristocratos/btop"
  url "https://github.com/aristocratos/btop/archive/refs/tags/v1.4.8.tar.gz"
  sha256 "67e07c21b770a6d884c5e50ba1d2cfc90732ea57459367d8732ec7ecbeb3be5f"
  license "Apache-2.0"
  version_scheme 1 # Migrate from 1.4.8-moonfruit to upstream versions.
  head "https://github.com/aristocratos/btop.git", branch: "main"

  bottle do
    root_url "https://ghcr.io/v2/moonfruit/bottle"
    manifest_sha256 "3a8873b5a95d22907297f4e7233c6f0109cef4dd8b155fbebd645575e5956b34"
    sha256 cellar: :any_skip_relocation, arm64_golden_gate: "199990188343f141e7f5d8966764685a4f9a5dba2253e582436cdb65c8d1ae5e"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:       "9919e3fdbef50b7913ac87d3093b838aa92ff98cbf6cdfb9535f3622ee711562"
    sha256 cellar: :any,                 arm64_linux:       "b5b5925ea69f2f2a980787bf802768703a0da9ca4f883a1461d94148b162445b"
    sha256 cellar: :any,                 x86_64_linux:      "96615b6463ae12a4cb2ce66ac7205a2e0b7470174131230b2a1aafe36c2ac30a"
  end

  keg_only :versioned_formula

  depends_on "lowdown" => :build

  on_macos do
    depends_on "coreutils" => :build
    depends_on "llvm" => :build if DevelopmentTools.clang_build_version <= 1600
  end

  fails_with :clang do
    build 1600
    cause "Requires C++23 support for `std::ranges::to`"
  end

  fails_with :gcc do
    version "13"
    cause "Requires C++23 support for `std::ranges::to`"
  end

  # Support ?, * and ** in disks_filter on macOS and Linux.
  patch :DATA

  deny_network_access!

  def install
    system "make", "CXX=#{ENV.cxx}", "STRIP=true"
    system "make", "PREFIX=#{prefix}", "install"
  end

  test do
    # The build will silently skip the manpage if it can't be built,
    # so let's double-check that it was.
    assert_path_exists man1/"btop.1"

    require "pty"
    require "io/console"

    config = (testpath/".config/btop")
    mkdir config/"themes"
    begin
      (config/"btop.conf").write <<~EOS
        #? Config file for btop v. #{version}

        update_ms=2000
        log_level=DEBUG
      EOS

      r, w, pid = PTY.spawn(bin/"btop", "--force-utf")
      r.winsize = [80, 130]
      sleep 5
      w.write "q"
    rescue Errno::EIO
      # Apple silicon raises EIO
    end

    log = (testpath/".local/state/btop.log").read
    # SMC is not available in VMs.
    log = log.lines.grep_v(/ERROR:.* SMC /).join if Hardware::CPU.virtualized?
    assert_match "===> btop++ v#{version}", log
    refute_match(/ERROR:/, log)
  ensure
    Process.kill("TERM", pid)
  end
end

__END__
diff --git a/src/btop_config.cpp b/src/btop_config.cpp
index 3f0b0b0..c96d451 100644
--- a/src/btop_config.cpp
+++ b/src/btop_config.cpp
@@ -200,4 +200,5 @@ namespace Config {
 
 		{"disks_filter", 		"#* Optional filter for shown disks, should be full path of a mountpoint, separate multiple values with whitespace \" \".\n"
+									"#* ? matches one character, * matches zero or more, and only ** can cross /. Example: /mnt/**/disk?\n"
 									"#* Only disks matching the filter will be shown. Prepend exclude= to only show disks not matching the filter. Examples: disks_filter=\"/boot /home/user\", disks_filter=\"exclude=/boot /home/user\""},
 
diff --git a/src/btop_disk_filter.hpp b/src/btop_disk_filter.hpp
new file mode 100644
index 0000000..6e91233
--- /dev/null
+++ b/src/btop_disk_filter.hpp
@@ -0,0 +1,54 @@
+// SPDX-License-Identifier: Apache-2.0
+
+#pragma once
+
+#include <algorithm>
+#include <string>
+#include <string_view>
+#include <vector>
+
+namespace Mem {
+	inline bool match_mountpoint(std::string_view pattern, std::string_view path) {
+		if (pattern.find_first_of("*?") == std::string_view::npos)
+			return pattern == path;
+
+		// matched[i] means the pattern so far matches the first i bytes of the path.
+		// Keep all possible endpoints to avoid backtracking through repeated wildcards.
+		std::vector<char> matched(path.size() + 1);
+		matched[0] = true;
+		for (size_t p = 0; p < pattern.size(); ++p) {
+			if (pattern[p] == '*') {
+				const bool recursive = pattern.substr(p).starts_with("**");
+				// A complete **/ component can also match zero directories.
+				const bool dirs = (p == 0 or pattern[p - 1] == '/') and pattern.substr(p).starts_with("**/");
+				bool reachable = false;
+				for (size_t i = 0; i < path.size(); ++i) {
+					reachable = (reachable or matched[i]) and (recursive or path[i] != '/');
+					if (reachable and (not dirs or path[i] == '/'))
+						matched[i + 1] = true;
+				}
+				p += dirs ? 2 : recursive ? 1 : 0;
+			}
+			else {
+				// Work backwards so each literal or '?' consumes exactly one character.
+				for (size_t i = path.size(); i > 0;) {
+					const auto end = i--;
+					if (pattern[p] == '?') {
+						// Skip UTF-8 continuation bytes.
+						while (i > 0 and (static_cast<unsigned char>(path[i]) & 0xc0) == 0x80)
+							matched[i--] = false;
+						matched[end] = matched[i] and path[i] != '/';
+					}
+					else
+						matched[end] = matched[i] and path[i] == pattern[p];
+				}
+				matched[0] = false;
+			}
+		}
+		return matched.back();
+	}
+
+	inline bool matches_disk_filter(const std::vector<std::string>& filter, std::string_view mountpoint) {
+		return std::ranges::any_of(filter, [&](const auto& pattern) { return match_mountpoint(pattern, mountpoint); });
+	}
+}
diff --git a/src/btop_menu.cpp b/src/btop_menu.cpp
index bcb64bf..7c93298 100644
--- a/src/btop_menu.cpp
+++ b/src/btop_menu.cpp
@@ -726,7 +726,7 @@ namespace Menu {
 				"Optional filter for shown disks.",
 				"",
-				"Should be full path of a mountpoint.",
-				"Separate multiple values with",
-				"whitespace \" \".",
+				"Space-separated mountpoint paths.",
+				"? matches one character, * zero or more.",
+				"Only ** can cross directory separators.",
 				"",
 				"Only disks matching the filter will be shown.",
diff --git a/src/btop_shared.hpp b/src/btop_shared.hpp
index 0abd18c..de7bcc7 100644
--- a/src/btop_shared.hpp
+++ b/src/btop_shared.hpp
@@ -33,4 +33,6 @@ tab-size = 4
 #include <unistd.h>
 
+#include "btop_disk_filter.hpp"
+
 // From `man 3 getifaddrs`: <net/if.h> must be included before <ifaddrs.h>
 // clang-format off
diff --git a/src/linux/btop_collect.cpp b/src/linux/btop_collect.cpp
index fe4c8ba..7caa387 100644
--- a/src/linux/btop_collect.cpp
+++ b/src/linux/btop_collect.cpp
@@ -2505,5 +2505,5 @@ namespace Mem {
 						//? Match filter if not empty
 						if (not filter.empty()) {
-							bool match = v_contains(filter, mountpoint);
+							bool match = matches_disk_filter(filter, mountpoint);
 							if ((filter_exclude and match) or (not filter_exclude and not match))
 								continue;
diff --git a/src/osx/btop_collect.cpp b/src/osx/btop_collect.cpp
index d894069..33eddec 100644
--- a/src/osx/btop_collect.cpp
+++ b/src/osx/btop_collect.cpp
@@ -1314,5 +1314,5 @@ namespace Mem {
 				//? Match filter if not empty
 				if (not filter.empty()) {
-					bool match = v_contains(filter, mountpoint);
+					bool match = matches_disk_filter(filter, mountpoint);
 					if ((filter_exclude and match) or (not filter_exclude and not match))
 						continue;
