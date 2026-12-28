class Bloodcode < Formula
  desc "Lean coding agent for the terminal, written in Blood"
  homepage "https://github.com/uhvesta/bloodcode"
  version "0.1.184"
  license "MIT"

  on_macos do
    depends_on macos: :sequoia

    on_arm do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.184/bloodcode-0.1.184-macos_arm64.tar.gz"
      sha256 "1b337f3ba8c08d942887bcb573f33f2417eb83f423f649fe283ddd8d5748a3fe"
    end

    on_intel do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.184/bloodcode-0.1.184-macos_x86_64.tar.gz"
      sha256 "4b38bf5b024498cde6738875fac2a37b4055d86c0271e6dba9914c053d1ac45a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.184/bloodcode-0.1.184-linux_arm64.tar.gz"
      sha256 "f88de2ee28ef143c80393745560af0118ecf9dffac0b0145649b08626c3ba6de"
    end

    on_intel do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.184/bloodcode-0.1.184-linux_x86_64.tar.gz"
      sha256 "be936eca051809a827dc201fa7af807b661738d46e03f7875facf5f3dcb78d18"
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
