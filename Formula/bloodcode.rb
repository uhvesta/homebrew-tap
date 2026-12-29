class Bloodcode < Formula
  desc "Lean coding agent for the terminal, written in Blood"
  homepage "https://github.com/uhvesta/bloodcode"
  version "0.1.276"
  license "MIT"

  on_macos do
    depends_on macos: :sequoia

    on_arm do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.276/bloodcode-0.1.276-macos_arm64.tar.gz"
      sha256 "fb486e491c9c3af93dd1ffbce1b3e63126197d3681b47bb189b7f1ecffcd187b"
    end

    on_intel do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.276/bloodcode-0.1.276-macos_x86_64.tar.gz"
      sha256 "1f46db497d71d88ea2cf139dec11481f1a66f8fa4321731ddb98387b88ce2959"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.276/bloodcode-0.1.276-linux_arm64.tar.gz"
      sha256 "a5511c086234601d562122bbc2ad2106491596594966b44bb0b3ba297e21984f"
    end

    on_intel do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.276/bloodcode-0.1.276-linux_x86_64.tar.gz"
      sha256 "75cff9ea3325135f15d402eb20902f4438fa4a354eed1922399cec4297dc14a5"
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
