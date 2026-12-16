# Template for Casks/swiftcast.rb in inhzus/homebrew-tap. The release workflow fills in
# version and sha256 and pushes it there.
cask "swiftcast" do
  version "0.13.2"
  sha256 "5226ae308181817cc83c1a4274143551043ba101998bb4083e269e0a80530735"

  url "https://github.com/inhzus/swiftcast/releases/download/v#{version}/SwiftCast-#{version}.zip"
  name "SwiftCast"
  desc "Fast, native app launcher"
  homepage "https://github.com/inhzus/swiftcast"

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "SwiftCast.app"

  uninstall quit: "io.zunish.swiftcast"

  zap trash: [
    "~/Library/Application Support/io.zunish.swiftcast",
    "~/Library/Preferences/io.zunish.swiftcast.plist",
  ]
end
