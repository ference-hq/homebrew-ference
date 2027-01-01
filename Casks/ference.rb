# RENDERED by devbin's formula built-in from the template below, for the tag
# below and the commit it names: edit the template, not this file, which the
# next render replaces.
#   template  packaging/homebrew/ference.rb
#   tag       v0.3.0
#   commit    f55aaffc2df182fbf5322cdf4fb6731b45c6bcb7
cask "ference" do
  version "0.3.0"
  sha256 "472ec0ead003ad259283e5cf5a4d06d29e73649f85aae188f1b3cf284328e978"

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
