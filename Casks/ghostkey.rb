cask "ghostkey" do
  arch arm: "arm64", intel: "x64"

  version "0.2.3"
  sha256 arm:   "9a742c9d1f9cf611c1dc9b1bae3b4b4dab152312957b172e2f3b219af58b8d99",
         intel: "63bba72cb342ccf39d14a8f68cd60d9bc4d479cb91ee8a0e007be186150a0b5e"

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
