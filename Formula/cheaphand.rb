class Cheaphand < Formula
  desc "Lean coding agent for the terminal, on GitHub's Copilot SDK"
  homepage "https://github.com/uhvesta/CheapHand"
  version "0.2.408"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.408/cheaphand-0.2.408-macos_arm64.tar.gz"
      sha256 "5babe3445568929684ed365c7fa8b39b6fb4da318ebe520e7ec87bd3dd7b1cd5"
    end

    on_intel do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.408/cheaphand-0.2.408-macos_x86_64.tar.gz"
      sha256 "731caaa228d49761f255a99ce1c3a36de5c5625a230193739a9d6a0b58ac1f76"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.408/cheaphand-0.2.408-linux_arm64.tar.gz"
      sha256 "6a345a53d303994f3374aeefa4589259dc5d0610e1f879e7167cb07d8968b3c4"
    end

    on_intel do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.408/cheaphand-0.2.408-linux_x86_64.tar.gz"
      sha256 "5bdf29b6a91ce608c7d2d002622d42ddeaa0015488df56f5a05a651a9daa59f5"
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
