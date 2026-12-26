class Cheaphand < Formula
  desc "Lean coding agent for the terminal, on GitHub's Copilot SDK"
  homepage "https://github.com/uhvesta/CheapHand"
  version "0.2.174"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.174/cheaphand-0.2.174-macos_arm64.tar.gz"
      sha256 "c7918ae96239738e47c88b1112b4e7b84c6fa8d13ff1b021b1175cf1c44cecf1"
    end

    on_intel do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.174/cheaphand-0.2.174-macos_x86_64.tar.gz"
      sha256 "2d6b3510f6b1157130f6dc610c648bb9136dc14469fbb1c39fc97533fb430d5a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.174/cheaphand-0.2.174-linux_arm64.tar.gz"
      sha256 "075f6da402b4bcce32e0cd0b292585389b50254ede8c166695d1ffd1539be954"
    end

    on_intel do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.174/cheaphand-0.2.174-linux_x86_64.tar.gz"
      sha256 "c9df03983d4f235c333151db9ebe9b57d8defa69a56f866d2bd8833762f44d72"
    end
  end

  def install
    bin.install "cheaphand"
    prefix.install "LICENSES-OF-CRATES.txt", "THIRD-PARTY-NOTICES.md"
    generate_completions_from_executable(bin/"cheaphand", "completions")
  end

  def caveats
    <<~EOS
      The first start offers to fetch the Copilot runtime (about 250 MB) into ~/.cheaphand.
      cheaphand uses the GitHub sign-in that is here, such as that of gh. The account needs Copilot.
      After an upgrade, run:
        cheaphand setup
    EOS
  end

  test do
    assert_match "cheaphand #{version}", shell_output("#{bin}/cheaphand --version")
  end
end
