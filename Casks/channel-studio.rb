# Rendered by tools/publish.sh from packaging/homebrew/channel-studio.rb.template in the
# Channel Studio source repo. Edit the template there, not this file.
cask "channel-studio" do
  version "0.3.2"
  sha256 "5bfc7c0a4e194369d2972143826da441eb5927129c1d846b631fe1e62b6818c9"

  url "https://github.com/aliBoushehri/channel-studio-releases/releases/download/v#{version}/ChannelStudio-#{version}.dmg"
  name "Channel Studio"
  desc "Plan, script and publish YouTube videos with AI agents"
  homepage "https://github.com/aliBoushehri/channel-studio-releases"

  livecheck do
    url "https://github.com/aliBoushehri/channel-studio-releases/releases/latest/download/appcast.xml"
    strategy :sparkle, &:short_version
  end

  # The app updates itself (Sparkle); brew upgrade --greedy also works.
  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "ChannelStudio.app"
  binary "#{appdir}/ChannelStudio.app/Contents/Helpers/studio"

  zap trash: [
    "~/Library/Application Support/ChannelStudio",
    "~/Library/Caches/app.channelstudio",
    "~/Library/HTTPStorages/app.channelstudio",
    "~/Library/HTTPStorages/app.channelstudio.binarycookies",
    "~/Library/Preferences/app.channelstudio.plist",
    "~/Library/Saved Application State/app.channelstudio.savedState",
  ]
end
