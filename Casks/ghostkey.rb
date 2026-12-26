cask "ghostkey" do
  arch arm: "arm64", intel: "x64"

  version "0.4.0"
  sha256 arm:   "b01d0c0d30f9c1b96dfe7867215908c0fd024c7667288ce880fbc6e5895f4e22",
         intel: "266e34fe44dce3d66775463d890a3609640743a65d113526ff3f906700c140a7"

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
