cask "ghostkey" do
  arch arm: "arm64", intel: "x64"

  version "0.2.2"
  sha256 arm:   "24eea0900c6b05f083561d71ead6e55795e27ace2455e263fee769b097d38b31",
         intel: "8712368813d063c4f8ef84f203f9dc4a2e069cd2bcb7be18b89596000c1b2e86"

  url "https://github.com/apmlabsdev/GhostKey-app/releases/download/v#{version}/ghostkey-macos-#{arch}.tar.gz"
  name "GhostKey"
  desc "100% offline Rust clipboard and screen-share secret shield with IDE companions"
  homepage "https://ghostkey.apmlabs.dev/"

  app "GhostKey.app"

  caveats <<~EOS
    GhostKey v#{version} is an unsigned indie build. If macOS Gatekeeper warns on first launch, run:
      xattr -cr /Applications/GhostKey.app
  EOS

  zap trash: [
    "~/Library/Application Support/APM Labs/GhostKey",
    "~/Library/LaunchAgents/dev.apmlabs.ghostkey.plist",
  ]
end
