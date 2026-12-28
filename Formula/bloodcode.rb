class Bloodcode < Formula
  desc "Lean coding agent for the terminal, written in Blood"
  homepage "https://github.com/uhvesta/bloodcode"
  version "0.1.87"
  license "MIT"

  on_macos do
    depends_on macos: :sequoia

    on_arm do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.87/bloodcode-0.1.87-macos_arm64.tar.gz"
      sha256 "d9f832a46f13d427da3f9d250fbe9fc430c812bbdbcf985a56a823783ff33832"
    end

    on_intel do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.87/bloodcode-0.1.87-macos_x86_64.tar.gz"
      sha256 "cc9d95863b54458b73f4dff4dad31ae2eede8168eb6f6e80fb9c4de86b55de8d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.87/bloodcode-0.1.87-linux_arm64.tar.gz"
      sha256 "2c4ded34067f2e22b96a557bb91a55daf34ca004138d90e309ef2202bb14ee37"
    end

    on_intel do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.87/bloodcode-0.1.87-linux_x86_64.tar.gz"
      sha256 "9a3ae8d82437629daf56748cdb54a528bc20afed2c26141954f8f74e4fc75671"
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
