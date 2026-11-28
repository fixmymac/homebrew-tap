cask "fixmymac" do
  version "0.3.1"
  sha256 "0000000000000000000000000000000000000000000000000000000000000000"

  url "https://github.com/kamalbuilds/ram-sentinel-releases/releases/download/v#{version}/FixMyMac.dmg"
  name "FixMyMac"
  desc "Menu-bar memory and swap watchdog that shows what to close"
  homepage "https://fixmymac.pro/"

  livecheck do
    url "https://kamalbuilds.github.io/ram-sentinel-releases/appcast.xml"
    strategy :sparkle
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :ventura

  app "FixMyMac.app"

  uninstall quit: "com.kamalbuilds.ram-sentinel"

  zap trash: "~/Library/Preferences/com.kamalbuilds.ram-sentinel.plist"
end
