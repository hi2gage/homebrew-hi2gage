cask "murmur" do
  version "0.1.0"
  sha256 "0000000000000000000000000000000000000000000000000000000000000000"

  url "https://github.com/hi2gage/murmur-releases/releases/download/v#{version}/Murmur-#{version}.zip"
  name "Murmur"
  desc "On-device dictation for the menu bar: hold fn, speak, paste"
  homepage "https://github.com/hi2gage/murmur-releases"

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Murmur.app"

  uninstall quit: "com.draftroomstudios.murmur"

  zap trash: "~/Library/Preferences/com.draftroomstudios.murmur.plist"
end
