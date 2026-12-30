class Bloodcode < Formula
  desc "Lean coding agent for the terminal, written in Blood"
  homepage "https://github.com/uhvesta/bloodcode"
  version "0.1.320"
  license "MIT"

  on_macos do
    depends_on macos: :sequoia

    on_arm do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.320/bloodcode-0.1.320-macos_arm64.tar.gz"
      sha256 "a396fe3f5583f023a27c2dba33562581167f6509b9645d77afe376a8ce079c6c"
    end

    on_intel do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.320/bloodcode-0.1.320-macos_x86_64.tar.gz"
      sha256 "4351f1a61465628cfbf2c3b4639d82141859382a0bcb5cf171a8937a5053f70e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.320/bloodcode-0.1.320-linux_arm64.tar.gz"
      sha256 "2cba83dfc57b290924891280ee6fb677450a32a3436a61d9fe0270c1cd5100e7"
    end

    on_intel do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.320/bloodcode-0.1.320-linux_x86_64.tar.gz"
      sha256 "4cc3029687a9b0899d6b76144bbdb6d3c18e6e4453cba53a64f4a506b458de1c"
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
