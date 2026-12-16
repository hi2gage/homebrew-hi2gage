cask "murmur" do
  version "0.0.2"
  sha256 "e8c53d5ed69b8ca88a7539ea6b0f4010d8363f8e69d4b04e1b16f2d3c9078403"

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
