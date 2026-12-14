cask "poement" do
  version "1.6.0"
  sha256 "979ac184bc4652f02baaf0e81ebe87162b449cf540ab825b1fa935cb065820a4"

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

  uninstall quit: "com.piankeshi.desktop"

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
