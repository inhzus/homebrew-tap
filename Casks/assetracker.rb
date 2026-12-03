# Template for Casks/assetracker.rb in inhzus/homebrew-tap. The release workflow fills in
# version and sha256 and pushes it there.
cask "assetracker" do
  version "0.1.0"
  sha256 "8517da4eecb4632f7379dcec4d4839224c97820c23b26bddeabfa5399beb605b"

  url "https://github.com/inhzus/assetracker/releases/download/v#{version}/Assetracker-#{version}.zip"
  name "Assetracker"
  desc "Track Chinese stock, ETF and mutual fund holdings with live profit and loss"
  homepage "https://github.com/inhzus/assetracker"

  depends_on macos: :golden_gate

  app "Assetracker.app"

  # Builds are ad-hoc signed, not notarized, so Gatekeeper would block the first launch.
  # Remove this once releases are notarized.
  postflight_steps do
    run "/usr/bin/xattr",
        args:           ["-dr", "com.apple.quarantine", "{{appdir}}/Assetracker.app"],
        writable_paths: ["{{appdir}}/Assetracker.app"]
  end

  uninstall quit: "io.zunish.assetracker"

  zap trash: [
    "~/Library/Application Support/Assetracker",
    "~/Library/Preferences/io.zunish.assetracker.plist",
  ]
end
