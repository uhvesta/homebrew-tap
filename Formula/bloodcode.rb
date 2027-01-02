class Bloodcode < Formula
  desc "Lean coding agent for the terminal, written in Blood"
  homepage "https://github.com/uhvesta/bloodcode"
  version "0.1.375"
  license "MIT"

  on_macos do
    depends_on macos: :sequoia

    on_arm do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.375/bloodcode-0.1.375-macos_arm64.tar.gz"
      sha256 "b4701c048788efdcbe7d7999c987f56746b600addb5ea15368b9d6582dda2db4"
    end

    on_intel do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.375/bloodcode-0.1.375-macos_x86_64.tar.gz"
      sha256 "c6872b841e587ae6f481740b7eabae58cc9b9cea3130743961fb20aa4a6b8d27"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.375/bloodcode-0.1.375-linux_arm64.tar.gz"
      sha256 "397b37e28b50b8a89c81017f4e9ca7ac1554c145718162c6d0b5550661320231"
    end

    on_intel do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.375/bloodcode-0.1.375-linux_x86_64.tar.gz"
      sha256 "d70ba6efeac9e4157d0138aba448569da2c45ecf1b2af3b7bc26b57f74b5402a"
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
