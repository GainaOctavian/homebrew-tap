cask "ghostkey" do
  arch arm: "arm64", intel: "x64"

  version "0.2.1"
  sha256 arm:   "e86288d10a065972fb3663694fa10ddd1340ce9a5cae9051e9cf1d70e6632cd7",
         intel: "d9bde7ebc68f4210df7978a53cf774dbe4f577726d999fa2993b72ee28ea43af"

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
