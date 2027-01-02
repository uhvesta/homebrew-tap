class Bloodcode < Formula
  desc "Lean coding agent for the terminal, written in Blood"
  homepage "https://github.com/uhvesta/bloodcode"
  version "0.1.370"
  license "MIT"

  on_macos do
    depends_on macos: :sequoia

    on_arm do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.370/bloodcode-0.1.370-macos_arm64.tar.gz"
      sha256 "e280ab5a1938e88063e69e63af93ed0db4c042d11a5502792c39a3765aea626b"
    end

    on_intel do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.370/bloodcode-0.1.370-macos_x86_64.tar.gz"
      sha256 "bd3877b2a31de46cd8182488987ef31daa5692ca2ec3fd0f4e881780c406fcd2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.370/bloodcode-0.1.370-linux_arm64.tar.gz"
      sha256 "9b56036da2615a66112e7d4723e9eed9c476de2ea9f62c6b59a69b61f5e228cc"
    end

    on_intel do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.370/bloodcode-0.1.370-linux_x86_64.tar.gz"
      sha256 "fb6aac4a156926d34a7cba8fc83b208ce95849792c4d7f7d98da2b65b7ea1a51"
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
