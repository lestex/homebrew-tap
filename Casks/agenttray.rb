cask "agenttray" do
  version "0.7.2"
  sha256 "688fabc2f3122c0d064f021be363751c9b0c1ffad99543ce31dac305c995d519"

  url "https://github.com/lestex/agenttray/releases/download/v#{version}/AgentTray-v#{version}.dmg"
  name "AgentTray"
  desc "Agent usage limits in the menu bar"
  homepage "https://github.com/lestex/agenttray"

  depends_on formula: "python@3.13"
  depends_on macos: :sonoma

  app "AgentTray.app"
  binary "#{appdir}/AgentTray.app/Contents/Resources/atcli"

  zap trash: [
    "~/Library/Caches/com.lestex.agenttray",
    "~/Library/Preferences/com.lestex.agenttray.plist",
  ]
end
