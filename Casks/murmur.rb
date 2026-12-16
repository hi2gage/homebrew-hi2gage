cask "murmur" do
  version "0.0.3"
  sha256 "f4c1a888372e5bcdbe3dfaaeb1308a48e605d389c17d68713229e1694305698b"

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
