class Cheaphand < Formula
  desc "Lean coding agent for the terminal, on GitHub's Copilot SDK"
  homepage "https://github.com/uhvesta/CheapHand"
  version "0.2.338"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.338/cheaphand-0.2.338-macos_arm64.tar.gz"
      sha256 "6fc4f38c2a10eb20e9b2464473abb9e4f0db120ce7496530b0f3125568af6379"
    end

    on_intel do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.338/cheaphand-0.2.338-macos_x86_64.tar.gz"
      sha256 "137ef9c5ef8a4bb8ea37afef038e0391fc7f80d35f978248fc657a4815ce2777"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.338/cheaphand-0.2.338-linux_arm64.tar.gz"
      sha256 "824811735bdfcfec889b5079a786c4ecaea80d63ebdd11f9fdf05697af2f053f"
    end

    on_intel do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.338/cheaphand-0.2.338-linux_x86_64.tar.gz"
      sha256 "c1d71c4819e6aec044ecfb6710540535a236578c8c81cc67debd769dd15056a0"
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
