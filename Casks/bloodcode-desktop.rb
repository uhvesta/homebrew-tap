cask "bloodcode-desktop" do
  version "0.1.316"
  sha256 "4e1676f6666f7389a0a54e0668a2e93877f87f537a8ce58f81c42361ab1237a6"

  url "https://github.com/uhvesta/bloodcode/releases/download/v#{version}/bloodcode-desktop-#{version}-macos.zip"
  name "Bloodcode"
  desc "Desktop app of the coding agent bloodcode, written in Blood"
  homepage "https://github.com/uhvesta/bloodcode"

  depends_on macos: :sequoia

  app "Bloodcode.app"

  # The app is signed by no developer that Apple knows, so macOS would refuse to open it from a
  # download until the quarantine mark comes off.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Bloodcode.app"]
  end

  caveats <<~EOS
    It keeps what it has in ~/.bloodcode. If you have the Rust app it was ported from, cheaphand,
    the first start takes over its settings and its Copilot runtime, and changes nothing there.
    Otherwise it offers to fetch the runtime (about 250 MB).
  EOS
end
