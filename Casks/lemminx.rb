cask "lemminx" do
  arch arm: "aarch_64", intel: "x86_64"
  os macos: "osx", linux: "linux"

  # Native binaries are versioned with the vscode-xml release.
  version "0.31.0"
  sha256 arm:          "462293d3b3b847ba005a2b16297910e7d7c389280a6cf1bb6ca18df11eff07a6",
         intel:        "6072e55c3cc63cd9f51cd06a1c42e1b81fd34292cb0ef41fa1998cb1e8685bf8",
         arm64_linux:  "e28fb4d9dcfa826afb163cc36b9f775a01bf8303ec401caa1e5eb8efe2748152",
         x86_64_linux: "66407ce55ccf6f333d4a52572e60b26de48aecbc165cf7c97ce111dc4d95d926"

  on_macos do
    caveats <<~EOS
      macOS may block #{token} on first launch because it lacks a Developer ID signature.
      If you trust "lemminx-#{os}-#{arch}", choose Open Anyway in System Settings →
      Privacy & Security, then restart the XML language server.
    EOS
  end

  url "https://github.com/redhat-developer/vscode-xml/releases/download/#{version}/lemminx-#{os}-#{arch}.zip"
  name "Eclipse LemMinX"
  desc "Standalone XML language server"
  homepage "https://github.com/eclipse-lemminx/lemminx"

  binary "lemminx-#{os}-#{arch}", target: "lemminx"
end
