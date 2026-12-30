class Bloodcode < Formula
  desc "Lean coding agent for the terminal, written in Blood"
  homepage "https://github.com/uhvesta/bloodcode"
  version "0.1.319"
  license "MIT"

  on_macos do
    depends_on macos: :sequoia

    on_arm do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.319/bloodcode-0.1.319-macos_arm64.tar.gz"
      sha256 "2a75eec6995e7c1e3294df17a89b3b9d20ede2d0ac4ce87b4b06e36c30ef7a3c"
    end

    on_intel do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.319/bloodcode-0.1.319-macos_x86_64.tar.gz"
      sha256 "8a6c2a5f4d6156dd516be8c31cfc8feceb35893490aeefecefde0477924609ba"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.319/bloodcode-0.1.319-linux_arm64.tar.gz"
      sha256 "3e2703774c0cf0bf6fdeb706363386412356469791b6d3d4f1bd0f7d7e27e961"
    end

    on_intel do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.319/bloodcode-0.1.319-linux_x86_64.tar.gz"
      sha256 "897f2971e30ce9493e249aaae6e6bb2e4a117cb94cdf536c0d0c12eb933cd43e"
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
