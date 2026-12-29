class Bloodcode < Formula
  desc "Lean coding agent for the terminal, written in Blood"
  homepage "https://github.com/uhvesta/bloodcode"
  version "0.1.315"
  license "MIT"

  on_macos do
    depends_on macos: :sequoia

    on_arm do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.315/bloodcode-0.1.315-macos_arm64.tar.gz"
      sha256 "71c5002734b1a457cebd0081e9a5dfe708e52d0448a8ca5bfe6c60ea6a7ab3ee"
    end

    on_intel do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.315/bloodcode-0.1.315-macos_x86_64.tar.gz"
      sha256 "bcaffa9695e2ba97eb2e836e6087eab71e195fc772f1d53a3d5f997f3e657f78"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.315/bloodcode-0.1.315-linux_arm64.tar.gz"
      sha256 "68811023705632867c48fa12ae3e4d79aed5cffd00c88ef7cff6c9709ee362bc"
    end

    on_intel do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.315/bloodcode-0.1.315-linux_x86_64.tar.gz"
      sha256 "9756e0723ecfd39037d8ce619845b5d9a89ecbac82016ff64e72ad0793328e96"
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
