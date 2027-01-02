class Bloodcode < Formula
  desc "Lean coding agent for the terminal, written in Blood"
  homepage "https://github.com/uhvesta/bloodcode"
  version "0.1.384"
  license "MIT"

  on_macos do
    depends_on macos: :sequoia

    on_arm do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.384/bloodcode-0.1.384-macos_arm64.tar.gz"
      sha256 "71ad469772513899a22b16ccae17830e9fb236e91af112fdcb784d7b281d81e9"
    end

    on_intel do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.384/bloodcode-0.1.384-macos_x86_64.tar.gz"
      sha256 "44355be6801cbd65a0fcc6574dbbe8939ad93d5cd3b6cefc1775bbfd55404be8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.384/bloodcode-0.1.384-linux_arm64.tar.gz"
      sha256 "a1e7253a94c3d2e3f519eee379387f72795f3c0d84d73869eddc0687efd4e235"
    end

    on_intel do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.384/bloodcode-0.1.384-linux_x86_64.tar.gz"
      sha256 "fae7d61e32253b532dfd8e02806f808989d184e861f460de448da3b3207051e4"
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
