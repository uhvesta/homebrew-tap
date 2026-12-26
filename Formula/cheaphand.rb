class Cheaphand < Formula
  desc "Lean coding agent for the terminal, on GitHub's Copilot SDK"
  homepage "https://github.com/uhvesta/CheapHand"
  version "0.2.98"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.98/cheaphand-0.2.98-macos_arm64.tar.gz"
      sha256 "9f94e16e9568392109abcadfcb47e13398dc2ba4e24cd3bfbd58a103db3fb670"
    end

    on_intel do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.98/cheaphand-0.2.98-macos_x86_64.tar.gz"
      sha256 "d2346367742c94448957c49e19e630182788aef5710c72f4678878ec64db5dc2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.98/cheaphand-0.2.98-linux_arm64.tar.gz"
      sha256 "4fc0c4669503ebf7fcdf64fb32163c25b84cd84050da7a83dfab96a46a1489e6"
    end

    on_intel do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.98/cheaphand-0.2.98-linux_x86_64.tar.gz"
      sha256 "0d55ba70a1e1389b68116f1630d50cedd1d3131e6ec3b3ca70a032896fb646a8"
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
