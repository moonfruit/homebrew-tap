cask "rar" do
  arch arm: "arm64", intel: "x64"

  on_arm do
    version "7.30"
    sha256 "c13cb0b0c28c20c2665183641cb98e603208f4ed0bce25eadaffa757ef4c2a49"

    livecheck do
      url "https://www.rarlab.com/download.htm"
      regex(/>\s*RAR\s+for\s+macOS\s+ARM64\s+v?(\d+(?:\.\d+)+)\s*</i)
    end
  end
  on_intel do
    version "7.23"
    sha256 "da1fb3c3d7748136c9b369b683d574b372cb1ed049a634a81f85d93918346d8f"

    livecheck do
      skip "Legacy version for Intel Macs"
    end
  end

  url "https://www.rarlab.com/rar/rarmacos-#{arch}-#{version.no_dots}.tar.gz"
  name "RAR Archiver"
  desc "Archive manager for data compression and backups"
  homepage "https://www.rarlab.com/"

  depends_on :macos

  binary "rar/rar"
  binary "rar/unrar"
  artifact "rar/default.sfx", target: "#{HOMEBREW_PREFIX}/lib/default.sfx"
  artifact "rar/rarfiles.lst", target: "#{HOMEBREW_PREFIX}/etc/rarfiles.lst"

  zap :not_required

  caveats <<~EOS
    #{token} is not signed by an identified developer, so macOS Gatekeeper
    blocks its first run after every install or upgrade. Either allow it in:
      System Settings → Privacy & Security → Allow Anyway
    or remove the quarantine attribute:
      xattr -dr com.apple.quarantine "#{staged_path}/rar"
  EOS
end
