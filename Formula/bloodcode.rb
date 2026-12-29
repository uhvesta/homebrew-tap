class Bloodcode < Formula
  desc "Lean coding agent for the terminal, written in Blood"
  homepage "https://github.com/uhvesta/bloodcode"
  version "0.1.314"
  license "MIT"

  on_macos do
    depends_on macos: :sequoia

    on_arm do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.314/bloodcode-0.1.314-macos_arm64.tar.gz"
      sha256 "0280d8c1d915a224568b829f2d33a7c606124d60b576f0f38e36316127010816"
    end

    on_intel do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.314/bloodcode-0.1.314-macos_x86_64.tar.gz"
      sha256 "36b09f99414b69a22221848f961dc77c331113e7555fd891aa9e4aec702c0d61"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.314/bloodcode-0.1.314-linux_arm64.tar.gz"
      sha256 "ce44a1995e875eec5e296b69b6cfd2aecd66135507ff63598cbb781880b0b96e"
    end

    on_intel do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.314/bloodcode-0.1.314-linux_x86_64.tar.gz"
      sha256 "d51d3f177ee69431c28bd9e432c64d59447465b816f95c742a7939d5af6dc81c"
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
