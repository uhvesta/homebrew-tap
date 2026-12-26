class Cheaphand < Formula
  desc "Lean coding agent for the terminal, on GitHub's Copilot SDK"
  homepage "https://github.com/uhvesta/CheapHand"
  version "0.2.99"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.99/cheaphand-0.2.99-macos_arm64.tar.gz"
      sha256 "61a4c52979dd90b42db32d3257cd1f7d5c6874cc042c5c75829a9f37837e6f7d"
    end

    on_intel do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.99/cheaphand-0.2.99-macos_x86_64.tar.gz"
      sha256 "2dab493c378ba1e3aafe7b8d42ec869b572249e9322bb877ec2b5cd7e8f769f2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.99/cheaphand-0.2.99-linux_arm64.tar.gz"
      sha256 "a916f32a46bce5f8a015af2c72c5f82fb91089cb57096c7ce455ec6c2c5b3c53"
    end

    on_intel do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.99/cheaphand-0.2.99-linux_x86_64.tar.gz"
      sha256 "b9837a6507fe69d3f8e4d48bc5cdcbcf3e1fb03c9f2e66057bb74a28464a5c1b"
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
