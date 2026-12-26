cask "cheaphand-desktop" do
  version "0.2.113"
  sha256 "7fd27f23d8b13842c8d631b8d70ab06d737d42e21c9938fa8dd8aa479823cf13"

  url "https://github.com/uhvesta/CheapHand/releases/download/v#{version}/cheaphand-desktop-#{version}-macos.zip"
  name "cheaphand"
  desc "Desktop app of the cheaphand coding agent"
  homepage "https://github.com/uhvesta/CheapHand"

  depends_on :macos

  app "cheaphand.app"

  # The app is signed by no developer that Apple knows, so macOS would refuse to open it from a
  # download until the quarantine mark comes off.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/cheaphand.app"]
  end

  caveats <<~EOS
    The first start offers to fetch the Copilot runtime (about 250 MB) into ~/.cheaphand.
    cheaphand uses the GitHub sign-in that is here, such as that of gh. The account needs Copilot.
  EOS
end
