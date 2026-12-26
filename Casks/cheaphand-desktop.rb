cask "cheaphand-desktop" do
  version "0.2.415"
  sha256 "2f97ed89ae4cd8743586ea00035f2100df44be5c754fa90e513a2113688f268c"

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
