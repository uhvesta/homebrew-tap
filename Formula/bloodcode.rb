class Bloodcode < Formula
  desc "Blood version of the cheaphand coding agent for the terminal"
  homepage "https://github.com/uhvesta/bloodcode"
  version "0.1.23"
  license "MIT"

  on_macos do
    depends_on macos: :sequoia

    on_arm do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.23/bloodcode-0.1.23-macos_arm64.tar.gz"
      sha256 "d7cc8c517542928b9b1bc2300832b2608ef61e16dac8845424d800923de871e0"
    end

    on_intel do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.23/bloodcode-0.1.23-macos_x86_64.tar.gz"
      sha256 "1faf526ff5a731f4b91ded7724fc96092cb58c422857439fb203930e2ec0e2e8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.23/bloodcode-0.1.23-linux_arm64.tar.gz"
      sha256 "6332b5704262cde89cac0c28579219d2e8a7545a274ba61310283de274f13330"
    end

    on_intel do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.23/bloodcode-0.1.23-linux_x86_64.tar.gz"
      sha256 "f539cb616b6df7840f9448535339682bdba6b093c82b5e62f4ff8f1278748cb0"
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
