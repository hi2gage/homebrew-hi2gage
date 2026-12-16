cask "murmur" do
  version "0.0.1"
  sha256 "9fe1b5a76b7f15e90b7b522d1a115b657cfd8e68405028402ecd76ad658bec43"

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
