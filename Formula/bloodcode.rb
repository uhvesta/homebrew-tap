class Bloodcode < Formula
  desc "Lean coding agent for the terminal, written in Blood"
  homepage "https://github.com/uhvesta/bloodcode"
  version "0.1.61"
  license "MIT"

  on_macos do
    depends_on macos: :sequoia

    on_arm do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.61/bloodcode-0.1.61-macos_arm64.tar.gz"
      sha256 "fca5780b17fe6c47ab5b4d64b755a6eb3a1250d411d4d1b0394b2350792cfbb8"
    end

    on_intel do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.61/bloodcode-0.1.61-macos_x86_64.tar.gz"
      sha256 "45dea9c9a7607fe17397c8d73d5cff024a84c6b4e9b6f0a3dfa3f7b47b144032"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.61/bloodcode-0.1.61-linux_arm64.tar.gz"
      sha256 "285f7bb3ffe92969f0e0073679001a8062477411c42b9a8fa97f79fc9ddf7156"
    end

    on_intel do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.61/bloodcode-0.1.61-linux_x86_64.tar.gz"
      sha256 "6c84b2cfe6244b9e3019af2b947510a87703c3eb4e349032f68f836f68e05534"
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
