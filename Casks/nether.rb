# Written for each release by apps/desktop/packaging/render-packages.sh of
# github.com/fzn0x/nether, from apps/desktop/packaging/homebrew/nether.rb.in:
# change that, not this.
cask "nether" do
  version "0.3.1"
  sha256 "7b784a3ddefa93d8343f388e0aad8691da53cc3b64518786a17b93e9792cca5e"

  url "https://github.com/fzn0x/nether/releases/download/v#{version}/nether-#{version}-macos-universal.dmg"
  name "Nether"
  desc "Markdown notes with databases, offline first"
  homepage "https://fzn0x.github.io/nether/"

  livecheck do
    url :url
    strategy :github_latest
  end

  # No auto_updates, though Nether updates itself: `brew upgrade` updates
  # it too.
  depends_on macos: :monterey

  app "Nether.app"

  # Nether's own folders. Vaults are folders you chose, which stay.
  zap trash: [
    "~/Library/Application Support/Nether",
    "~/Library/Caches/io.github.fzn0x.nether",
    "~/Library/Caches/Nether",
    "~/Library/HTTPStorages/io.github.fzn0x.nether",
    "~/Library/Logs/Nether",
    "~/Library/Preferences/io.github.fzn0x.nether.plist",
    "~/Library/Saved Application State/io.github.fzn0x.nether.savedState",
    "~/Library/WebKit/io.github.fzn0x.nether",
  ]

  caveats <<~EOS
    Nether is not notarized by Apple yet, so macOS blocks it the first time
    you open it. Allow it once in System Settings > Privacy & Security >
    Open Anyway, or run:
      xattr -dr com.apple.quarantine #{appdir}/Nether.app
  EOS
end
