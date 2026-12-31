# RENDERED by devbin's formula built-in from the template below, for the tag
# below and the commit it names: edit the template, not this file, which the
# next render replaces.
#   template  packaging/homebrew/ference.rb
#   tag       v0.2.3
#   commit    a3a7f07b76bb80d61c76621e3e2bb05d393e4cba
cask "ference" do
  version "0.2.3"
  sha256 "852a67d1778941dd54a329296aa36a4441f8c139c3e305a3304df7a756cfaf2a"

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
