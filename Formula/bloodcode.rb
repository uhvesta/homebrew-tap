class Bloodcode < Formula
  desc "Blood version of the cheaphand coding agent for the terminal"
  homepage "https://github.com/uhvesta/bloodcode"
  version "0.1.30"
  license "MIT"

  on_macos do
    depends_on macos: :sequoia

    on_arm do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.30/bloodcode-0.1.30-macos_arm64.tar.gz"
      sha256 "61734bf809bfaf7e13425f25ca5c18357c5bf1d24ee43ae34c4c561ff385af83"
    end

    on_intel do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.30/bloodcode-0.1.30-macos_x86_64.tar.gz"
      sha256 "044b390f82a7fa5eeeb37142810004b627fb6a99146c00e7d8489c11fa54ac52"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.30/bloodcode-0.1.30-linux_arm64.tar.gz"
      sha256 "6da4d328c2234b60588a18d3fa827bac11babe5d5d0ee2b879951f32d92fad3f"
    end

    on_intel do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.30/bloodcode-0.1.30-linux_x86_64.tar.gz"
      sha256 "3d819f4ba8f091393b464a67527e08b6197a0d3fbdd3f38af87889e5e5ec00d5"
    end
  end

  def install
    bin.install "bloodcode"
    prefix.install "LICENSE-APACHE.txt", "LICENSES-OF-BLOOD.txt", "THIRD-PARTY-NOTICES.md"
    generate_completions_from_executable(bin/"bloodcode", "completions")
  end

  def caveats
    <<~EOS
      It keeps what it has in ~/.bloodcode, beside the Rust app's ~/.cheaphand. If you have that one,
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
