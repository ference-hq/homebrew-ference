# RENDERED by devbin's formula built-in from the template below, for the tag
# below and the commit it names: edit the template, not this file, which the
# next render replaces.
#   template  packaging/homebrew/ference.rb
#   tag       v0.2.2
#   commit    c38e4325ff6d59212055a417e76bdad2a0253c89
cask "ference" do
  version "0.2.2"
  sha256 "b6a5ec35c07c39a14e9ed115e0b8ea00c3d3c68a717f14c5850e5cf03ee0514d"

  url "https://github.com/ference-hq/ference/releases/download/v#{version}/Ference.app.zip"
  name "Ference"
  desc "Spreadsheet for inference, with AI prompts and functions"
  homepage "https://github.com/ference-hq/ference"

  # Ference can put a new version in place by itself.
  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :golden_gate

  app "Ference.app"
  binary "#{appdir}/Ference.app/Contents/Helpers/ference"

  # The workspaces are the person's own, so they stay. The key is in the Keychain, and
  # Ference takes it out: Settings, Remove.
  zap trash: [
    "~/Library/Application Support/Ference",
    "~/Library/Caches/com.geodica.ference",
    "~/Library/HTTPStorages/com.geodica.ference",
    "~/Library/HTTPStorages/com.geodica.ference.binarycookies",
    "~/Library/Preferences/com.geodica.ference.plist",
    "~/Library/WebKit/com.geodica.ference",
  ]
end
