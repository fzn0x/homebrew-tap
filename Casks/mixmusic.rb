# Written for each release by tools/cask of github.com/fzn0x/mixmusic, from
# packaging/homebrew/mixmusic.rb.tmpl: change that, not this.
cask "mixmusic" do
  version "0.5.14"
  sha256 "9f499d6b5619fcbda5926c8be3205c55b961e747f6ed3d7ec71b67326f9dd060"

  url "https://github.com/fzn0x/mixmusic/releases/download/v#{version}/mixmusic-#{version}-macos-universal.dmg"
  name "MixMusic"
  desc "Spotify and YouTube Music in one customizable player"
  homepage "https://fzn0x.github.io/mixmusic/"

  livecheck do
    url :url
    strategy :github_latest
  end

  # No auto_updates, though MixMusic updates itself: `brew upgrade` updates
  # it too.
  depends_on macos: :monterey

  app "MixMusic.app"

  zap trash: [
    "~/Library/Application Support/MixMusic",
    "~/Library/Caches/app.mixmusic.desktop",
    "~/Library/Caches/MixMusic",
    "~/Library/HTTPStorages/app.mixmusic.desktop",
    "~/Library/Logs/MixMusic",
    "~/Library/Preferences/app.mixmusic.desktop.plist",
    "~/Library/Saved Application State/app.mixmusic.desktop.savedState",
    "~/Library/WebKit/app.mixmusic.desktop",
  ]

  caveats <<~EOS
    MixMusic is not notarized by Apple yet, so macOS can't check it and
    blocks it the first time you open it. Allow it once in System Settings ›
    Privacy & Security › Open Anyway, or run:
      xattr -dr com.apple.quarantine #{appdir}/MixMusic.app
  EOS
end
