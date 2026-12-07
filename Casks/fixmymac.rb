cask "fixmymac" do
  version "0.3.4"
  sha256 "74f092d55930019271d69d9e04d7e4be2349775c33ee8a981199b3d509767d6f"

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
