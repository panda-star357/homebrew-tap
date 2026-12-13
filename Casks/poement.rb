cask "poement" do
  version "1.4.0"
  sha256 "12f074427d7557a274763e636a47b6527e4a7cdd9226ab7485446d84c471f69d"

  url "https://github.com/panda-star357/poement/releases/download/v#{version}/Poement-macos-universal.dmg",
      verified: "github.com/panda-star357/poement/"
  name "Poement"
  name "片刻 · 诗"
  desc "Quiet offline poetry reader for the macOS desktop"
  homepage "https://github.com/panda-star357/poement"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :sonoma"

  app "Poement.app"

  uninstall launchctl: "com.piankeshi.desktop",
            quit:      "com.piankeshi.desktop"

  zap trash: [
    "~/Library/Application Support/PianKeShi",
    "~/Library/LaunchAgents/com.piankeshi.desktop.plist",
  ]

  caveats <<~EOS
    Poement is ad-hoc signed and not notarized by Apple.
    If macOS blocks the first launch, open System Settings → Privacy & Security,
    choose "Open Anyway", or run:
      xattr -d com.apple.quarantine "#{appdir}/Poement.app"
  EOS
end
