class Bloodcode < Formula
  desc "Lean coding agent for the terminal, written in Blood"
  homepage "https://github.com/uhvesta/bloodcode"
  version "0.1.330"
  license "MIT"

  on_macos do
    depends_on macos: :sequoia

    on_arm do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.330/bloodcode-0.1.330-macos_arm64.tar.gz"
      sha256 "dbbf08e81571e47a4c9ebca0460599f043b51a456713ce83ec3b9d3b300b29e8"
    end

    on_intel do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.330/bloodcode-0.1.330-macos_x86_64.tar.gz"
      sha256 "4ab66195396007baca2fd055ca1c38c0cf0c4472ba19c512315eb60a8869b297"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.330/bloodcode-0.1.330-linux_arm64.tar.gz"
      sha256 "36b883f987eb9d83cd265f3d25b9423a168bfbf3c1ebac59cc4961d1920c86a3"
    end

    on_intel do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.330/bloodcode-0.1.330-linux_x86_64.tar.gz"
      sha256 "047648449b16c7243546706d9ceee10a1cfe9450340af40ef1c92d0caa2081cd"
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
