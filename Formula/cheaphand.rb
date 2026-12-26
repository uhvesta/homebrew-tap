class Cheaphand < Formula
  desc "Lean coding agent for the terminal, on GitHub's Copilot SDK"
  homepage "https://github.com/uhvesta/CheapHand"
  version "0.2.94"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.94/cheaphand-0.2.94-macos_arm64.tar.gz"
      sha256 "00aa94cf802b8b0d22fcdbdd9929d4b29ea0750d4c5691baf97c2c2b8ee2b474"
    end

    on_intel do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.94/cheaphand-0.2.94-macos_x86_64.tar.gz"
      sha256 "e79304c0b497468b3b714213a6d7cf2f83ff9637ef9522bcc569ee6a9b869b00"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.94/cheaphand-0.2.94-linux_arm64.tar.gz"
      sha256 "188e2f8bafe7481e3e900250c752c5f398f1b739d62832610b0eb07ea95c3930"
    end

    on_intel do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.94/cheaphand-0.2.94-linux_x86_64.tar.gz"
      sha256 "e46c9e55796ebae140bb6adb3f297db36ace83a1a764530851f20a0d26eb94c3"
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
