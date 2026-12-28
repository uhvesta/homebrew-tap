class Bloodcode < Formula
  desc "Lean coding agent for the terminal, written in Blood"
  homepage "https://github.com/uhvesta/bloodcode"
  version "0.1.202"
  license "MIT"

  on_macos do
    depends_on macos: :sequoia

    on_arm do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.202/bloodcode-0.1.202-macos_arm64.tar.gz"
      sha256 "8f6629480eb55242cc1fa0290bfb58cb11a73ae2945c01b8eb63f9b033a5efff"
    end

    on_intel do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.202/bloodcode-0.1.202-macos_x86_64.tar.gz"
      sha256 "63c933a24bd186eccda72bfa289d0717ba719552aa5ccea9f75953d4a01301e3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.202/bloodcode-0.1.202-linux_arm64.tar.gz"
      sha256 "d4d88728e31fc6b735458215dbe8c82e9b357db5e364d5cc5aa619da7c092d67"
    end

    on_intel do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.202/bloodcode-0.1.202-linux_x86_64.tar.gz"
      sha256 "84df2deca0a64e4ce957ee28e5b88b38601d261569b4bbec7585a7caa90789a1"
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
