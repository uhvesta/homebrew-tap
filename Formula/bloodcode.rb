class Bloodcode < Formula
  desc "Lean coding agent for the terminal, written in Blood"
  homepage "https://github.com/uhvesta/bloodcode"
  version "0.1.383"
  license "MIT"

  on_macos do
    depends_on macos: :sequoia

    on_arm do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.383/bloodcode-0.1.383-macos_arm64.tar.gz"
      sha256 "4b743e82067b529164e366909509e58b66b98aaff1a88e2e92271028dd487100"
    end

    on_intel do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.383/bloodcode-0.1.383-macos_x86_64.tar.gz"
      sha256 "e4cc491da627ac00845ec7b1e13f273dc42cbd0374f827d877c4cd57418fedbe"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.383/bloodcode-0.1.383-linux_arm64.tar.gz"
      sha256 "74b4561ace6bdf057f3fe99ad2c260aabe1a7e862de3c64e0b44a221a33ff8da"
    end

    on_intel do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.383/bloodcode-0.1.383-linux_x86_64.tar.gz"
      sha256 "f4c7c9784f7277b46077658e29e8a43426d4db9a7491a7a60b06a4e2ce881ee4"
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
