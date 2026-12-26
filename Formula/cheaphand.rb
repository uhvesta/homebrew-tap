class Cheaphand < Formula
  desc "Lean coding agent for the terminal, on GitHub's Copilot SDK"
  homepage "https://github.com/uhvesta/CheapHand"
  version "0.2.117"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.117/cheaphand-0.2.117-macos_arm64.tar.gz"
      sha256 "bc9fa851a8c4fd94700ceb7e61da259ffa1dac99997e2ecd3b8e51412b4332bd"
    end

    on_intel do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.117/cheaphand-0.2.117-macos_x86_64.tar.gz"
      sha256 "cb01afc5a6f37a26437a7f3980fea8fd18cadb340f1cba11ccc0d66e68b0b2bb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.117/cheaphand-0.2.117-linux_arm64.tar.gz"
      sha256 "7c135289e8f40a6ca48a2eb08603248c1d016b35c1266ea1f825aca6e0cff1ef"
    end

    on_intel do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.117/cheaphand-0.2.117-linux_x86_64.tar.gz"
      sha256 "452230340c7ec3e45663f1ef6b9bbe04482151c348107cd77bdc11a9eea27751"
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
