class Cheaphand < Formula
  desc "Lean coding agent for the terminal, on GitHub's Copilot SDK"
  homepage "https://github.com/uhvesta/CheapHand"
  version "0.2.102"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.102/cheaphand-0.2.102-macos_arm64.tar.gz"
      sha256 "123ba63afbf5abb5b71d02d2f6f3991ced1f00a69ad0960d1f7a38926afb974d"
    end

    on_intel do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.102/cheaphand-0.2.102-macos_x86_64.tar.gz"
      sha256 "dece812889ec08a1769e93b103e8935d1002fbd8bc1f06a89c3082988ace2b72"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.102/cheaphand-0.2.102-linux_arm64.tar.gz"
      sha256 "d1a1dca809bd60f9e2a9772151961c2fd54272e4e3ad9ce197dd0445af41e3b2"
    end

    on_intel do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.102/cheaphand-0.2.102-linux_x86_64.tar.gz"
      sha256 "ba3a46f705b1ef48908895d52babe33aedc082dfa828075d8ad7be8784961884"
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
