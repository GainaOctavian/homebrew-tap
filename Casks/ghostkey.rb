cask "ghostkey" do
  arch arm: "arm64", intel: "x64"

  version "0.2.0"
  sha256 arm:   "454a15db686676aa29bd9ded061b4312e062ce758ed6cd10656565b30f7a1f45",
         intel: "267b9707a5f851ca8563fb5b8198f21ff72ff3042b1a9a25470bb5c92b33102c"

  url "https://github.com/GainaOctavian/GhostKey-app/releases/download/v#{version}/ghostkey-macos-#{arch}.tar.gz"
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
