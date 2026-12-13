cask "poement" do
  version "1.4.2"
  sha256 "3f9375245d91e245cef0eeaaf31ffaa364451303980edb9aee3a8acc56fcd0ac"

  url "https://github.com/panda-star357/poement/releases/download/v#{version}/Poement-macos-universal.dmg"
  name "Poement"
  name "片刻 · 诗"
  desc "Quiet offline poetry reader for the macOS desktop"
  homepage "https://github.com/panda-star357/poement"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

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
