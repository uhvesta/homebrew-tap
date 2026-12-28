class Bloodcode < Formula
  desc "Lean coding agent for the terminal, written in Blood"
  homepage "https://github.com/uhvesta/bloodcode"
  version "0.1.130"
  license "MIT"

  on_macos do
    depends_on macos: :sequoia

    on_arm do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.130/bloodcode-0.1.130-macos_arm64.tar.gz"
      sha256 "93c53df22c7928543b850a612e405bf76867e02f8a521be02863fbab7043ec28"
    end

    on_intel do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.130/bloodcode-0.1.130-macos_x86_64.tar.gz"
      sha256 "7a8c3fb78c543618d4c841f4b82b5312d89cf9fae715e45ce63ba41e0cc63f7c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.130/bloodcode-0.1.130-linux_arm64.tar.gz"
      sha256 "1a81df485c9958f1ec49160eb5ab0ec3de69988dfa4e46d794b76c6df84bc4d2"
    end

    on_intel do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.130/bloodcode-0.1.130-linux_x86_64.tar.gz"
      sha256 "ea7b64b12f619467e49c88bd12c522b9e22384aa2b3e097a184a7ec49534fe7a"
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
