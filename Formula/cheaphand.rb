class Cheaphand < Formula
  desc "Lean coding agent for the terminal, on GitHub's Copilot SDK"
  homepage "https://github.com/uhvesta/CheapHand"
  version "0.2.396"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.396/cheaphand-0.2.396-macos_arm64.tar.gz"
      sha256 "494ecfe49c4203fbf2dc7fff73302e1e7bee088058af6b18af0edd76a4f6a726"
    end

    on_intel do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.396/cheaphand-0.2.396-macos_x86_64.tar.gz"
      sha256 "d0c5b3e3464db1d827c75733f9ed560bda1e880f63518b5830b6793530493761"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.396/cheaphand-0.2.396-linux_arm64.tar.gz"
      sha256 "445422711f150101c18e2d3c05e11462efdb2f092412706e52887d6459353fb4"
    end

    on_intel do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.396/cheaphand-0.2.396-linux_x86_64.tar.gz"
      sha256 "4978afaa14d03b8f23256d40489d37cc3b6b7b8353e1a52b035caee7884d3f52"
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
