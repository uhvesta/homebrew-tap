class Bloodcode < Formula
  desc "Lean coding agent for the terminal, written in Blood"
  homepage "https://github.com/uhvesta/bloodcode"
  version "0.1.364"
  license "MIT"

  on_macos do
    depends_on macos: :sequoia

    on_arm do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.364/bloodcode-0.1.364-macos_arm64.tar.gz"
      sha256 "e5a25801907d8d4467c595f77148608b67c0d88d99339483dee2516aab691d29"
    end

    on_intel do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.364/bloodcode-0.1.364-macos_x86_64.tar.gz"
      sha256 "1ee223e238faa48964f26a35683193610fb8f64e0f2c267aa4b1c3961354bc01"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.364/bloodcode-0.1.364-linux_arm64.tar.gz"
      sha256 "2e4f809ad92aa862349f649f4e063774a6537274acef80b773463373aa432472"
    end

    on_intel do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.364/bloodcode-0.1.364-linux_x86_64.tar.gz"
      sha256 "d8631179158c113339adbbbbb36180db8b13656337b941c044b32c3a15f7fd93"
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
