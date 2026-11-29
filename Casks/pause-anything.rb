cask "pause-anything" do
  arch arm: "arm64", intel: "x64"

  version "1.0.0"
  sha256 arm:   "b23678a76fcdaa13f1441be901f67bc30b98288178e42c00614dc8ab56c98fa5",
         intel: "6cc38e12f223820043b1c4f27bad7543dfa3d94e8cc7476075b2307fe354a85b"

  url "https://github.com/hollowbit-dev/pause-anything/releases/download/v#{version}/PauseAnything-#{version}-mac-#{arch}.dmg"
  name "Pause Anything"
  desc "Pause any offline game with one key"
  homepage "https://hollowbit.dev/pause-anything/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "Pause Anything.app"

  uninstall quit: "dev.hollowbit.pauseanything"

  zap trash: "~/Library/Preferences/dev.hollowbit.pauseanything.plist"

  caveats <<~EOS
    Pause Anything is free and open source but not yet signed by Apple.
    Open it once, then go to System Settings > Privacy & Security > Open Anyway.
    Online games disconnect if you pause them. The Intel version is untested.
  EOS
end
