cask "ghostkey" do
  arch arm: "arm64", intel: "x64"

  version "0.3.1"
  sha256 arm:   "565272cfbb9b82555553f08dc726aad795abc52037195d0e5ab64ceb7921d678",
         intel: "55338675b54b159ebfabef5a5692be64334abc32e86d2d140cf5a78d9c82d1a6"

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
