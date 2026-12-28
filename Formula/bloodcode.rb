class Bloodcode < Formula
  desc "Blood version of the cheaphand coding agent for the terminal"
  homepage "https://github.com/uhvesta/bloodcode"
  version "0.1.29"
  license "MIT"

  on_macos do
    depends_on macos: :sequoia

    on_arm do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.29/bloodcode-0.1.29-macos_arm64.tar.gz"
      sha256 "0a5f35760122705d5058764e4c2b3fa1f2ba79ac575fa44ebe5d8d472eee5854"
    end

    on_intel do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.29/bloodcode-0.1.29-macos_x86_64.tar.gz"
      sha256 "dccd7ca7f757e9ec8324827763bbfce21b0599208e8e75be55fa50293a411cc0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.29/bloodcode-0.1.29-linux_arm64.tar.gz"
      sha256 "2f0a24c25369f65c861d90e8f52220e224feabefe1cec075a4074fda16a43d61"
    end

    on_intel do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.29/bloodcode-0.1.29-linux_x86_64.tar.gz"
      sha256 "5c1d2538e2c782d5f9b1a3958c21bb8e8c00debd81f99908de3190a525cba307"
    end
  end

  def install
    bin.install "bloodcode"
    prefix.install "LICENSE-APACHE.txt", "LICENSES-OF-BLOOD.txt", "THIRD-PARTY-NOTICES.md"
    generate_completions_from_executable(bin/"bloodcode", "completions")
  end

  def caveats
    <<~EOS
      It keeps what it has in ~/.bloodcode, beside the Rust app's ~/.cheaphand. If you have that one,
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
