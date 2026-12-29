class Bloodcode < Formula
  desc "Lean coding agent for the terminal, written in Blood"
  homepage "https://github.com/uhvesta/bloodcode"
  version "0.1.204"
  license "MIT"

  on_macos do
    depends_on macos: :sequoia

    on_arm do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.204/bloodcode-0.1.204-macos_arm64.tar.gz"
      sha256 "0a448d04cfa15c1256214f56e36793fceee0413ae9162e9a450d21f6baade10e"
    end

    on_intel do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.204/bloodcode-0.1.204-macos_x86_64.tar.gz"
      sha256 "e3c54ce0cf150cc5956af3ecade92ce06fe511082dbee1a198cb2a2d5d157e1e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.204/bloodcode-0.1.204-linux_arm64.tar.gz"
      sha256 "5387d8f7a9eaad3d3060c1d0004ecaa7a886e5f2c9f47968de3a244ec9e5be5c"
    end

    on_intel do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.204/bloodcode-0.1.204-linux_x86_64.tar.gz"
      sha256 "d484f69581eabb6fe7ca09137506ac27c828d4f4a496caa92dfab32fbce32827"
    end
  end

  def install
    bin.install "bloodcode"
    pkgshare.install "grammars"
    prefix.install "LICENSE-APACHE.txt", "LICENSES-OF-BLOOD.txt", "THIRD-PARTY-NOTICES.md"
    generate_completions_from_executable(bin/"bloodcode", "completions")
  end

  def caveats
    <<~EOS
      It keeps what it has in ~/.bloodcode. If you have the Rust app it was ported from, cheaphand,
      the first start takes over its settings and its Copilot runtime, and changes nothing there.
      Otherwise it offers to fetch the runtime (about 250 MB).
      After an upgrade, run:
        bloodcode setup
    EOS
  end

  test do
    assert_match "bloodcode #{version}", shell_output("#{bin}/bloodcode --version")
  end
end
