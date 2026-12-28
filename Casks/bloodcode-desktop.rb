cask "bloodcode-desktop" do
  version "0.1.39"
  sha256 "385cc99ed33fac04fe09bf79f088ea9d6580c2ca6527f0a03ca90b354912d47f"

  url "https://github.com/uhvesta/bloodcode/releases/download/v#{version}/bloodcode-desktop-#{version}-macos.zip"
  name "Bloodcode"
  desc "Desktop app of bloodcode, the Blood version of cheaphand"
  homepage "https://github.com/uhvesta/bloodcode"

  depends_on macos: :sequoia

  app "Bloodcode.app"

  # The app is signed by no developer that Apple knows, so macOS would refuse to open it from a
  # download until the quarantine mark comes off.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Bloodcode.app"]
  end

  caveats <<~EOS
    It keeps what it has in ~/.bloodcode, beside the Rust app's ~/.cheaphand. If you have that one,
    the first start takes over its settings and its Copilot runtime, and changes nothing there.
    Otherwise it offers to fetch the runtime (about 250 MB).
  EOS
end
