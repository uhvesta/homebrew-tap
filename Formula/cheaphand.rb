class Cheaphand < Formula
  desc "Lean coding agent for the terminal, on GitHub's Copilot SDK"
  homepage "https://github.com/uhvesta/CheapHand"
  version "0.2.351"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.351/cheaphand-0.2.351-macos_arm64.tar.gz"
      sha256 "993683f2f0a05462406ab00427a36b87d2d62ef8a7800aab59e1bda1d5feb662"
    end

    on_intel do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.351/cheaphand-0.2.351-macos_x86_64.tar.gz"
      sha256 "9114eb1d671efb708171f1deb18a4880204e2e937ee74f9efd3078b2558f43c9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.351/cheaphand-0.2.351-linux_arm64.tar.gz"
      sha256 "d39adc9fbae2aafe50293f02ed8f9c5276268aa413875ab0781ecde82e1b85c5"
    end

    on_intel do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.351/cheaphand-0.2.351-linux_x86_64.tar.gz"
      sha256 "a9435ce84b31b87d91ff6ea6a07bd1c882096443bfd8397292dab354cf706a84"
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
