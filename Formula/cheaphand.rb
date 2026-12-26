class Cheaphand < Formula
  desc "Lean coding agent for the terminal, on GitHub's Copilot SDK"
  homepage "https://github.com/uhvesta/CheapHand"
  version "0.2.111"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.111/cheaphand-0.2.111-macos_arm64.tar.gz"
      sha256 "4ffbf0292fe509597ac2f3f5332a699c648f610944471ec1e0ac8eaaca734642"
    end

    on_intel do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.111/cheaphand-0.2.111-macos_x86_64.tar.gz"
      sha256 "48ca0758bad2e3736b9d9bd4033bad8a928efc52979a991d452135a66c65312b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.111/cheaphand-0.2.111-linux_arm64.tar.gz"
      sha256 "3bb3db436bbd8e042bd9f7f799084b6e240f022b89e6b7da15c1963ec2767508"
    end

    on_intel do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.111/cheaphand-0.2.111-linux_x86_64.tar.gz"
      sha256 "f6008c43d5621f2281ab865a1f1434fb9f9f1bfffb1f2991c40a6f0b8053cb52"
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
