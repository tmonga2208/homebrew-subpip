# SubPIP for Mac, for Homebrew: brew install --cask tmonga2208/subpip/subpip
# Written by the subpip-mac build for each release (Homebrew/Casks/subpip.rb.template); don't edit by hand.
cask "subpip" do
  version "0.6.3"
  sha256 "6d517128e1066dac705a14bd9fdda28fe7dbf0c6c848319a5ac15e5cb4720bfe"

  url "https://subpip.online/download/mac/v/#{version}"
  name "SubPIP for Mac"
  desc "Float any video or song on top of your work, with live captions and translation"
  homepage "https://subpip.online/mac"

  # SubPIP updates itself (Sparkle) once it is activated with a licence key
  auto_updates true
  depends_on macos: :sequoia

  app "SubPIP.app"

  # SubPIP is signed with its developer's own certificate and isn't sold through the App Store,
  # so macOS can't check it with Apple. Homebrew just checked the download against the fingerprint
  # above; this lets SubPIP open the first time without Privacy & Security › Open Anyway.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/SubPIP.app"], must_succeed: false
  end

  uninstall quit: "online.subpip.mac"

  zap trash: [
    "~/Library/Logs/SubPIP",
    "~/Library/Preferences/online.subpip.mac.plist",
  ]

  caveats <<~EOS
    SubPIP opens with the licence key from your SubPIP for Mac email.
    Click the SubPIP icon in the menu bar and paste the key.
    No key yet? Get one at https://subpip.online/mac
  EOS
end
