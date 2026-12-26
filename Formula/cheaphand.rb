class Cheaphand < Formula
  desc "Lean coding agent for the terminal, on GitHub's Copilot SDK"
  homepage "https://github.com/uhvesta/CheapHand"
  version "0.2.416"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.416/cheaphand-0.2.416-macos_arm64.tar.gz"
      sha256 "bbe955283799db8131a209a57bad1eb3c42d1e4cf73cd22746626ea6593f57b6"
    end

    on_intel do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.416/cheaphand-0.2.416-macos_x86_64.tar.gz"
      sha256 "41efb0eacc294d2c46d51b617729f0715388715b95331e348e58575d0f9fcd63"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.416/cheaphand-0.2.416-linux_arm64.tar.gz"
      sha256 "29b3d573125f3b2accfa61240538da5d5adae18266eee7c993ecbd23b31a224e"
    end

    on_intel do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.416/cheaphand-0.2.416-linux_x86_64.tar.gz"
      sha256 "a9ac9d01f7b5108f50dd672a57b6fbe86d9c1e0834cb91a3fc23aad29aae9108"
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
