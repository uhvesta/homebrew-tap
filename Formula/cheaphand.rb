class Cheaphand < Formula
  desc "Lean coding agent for the terminal, on GitHub's Copilot SDK"
  homepage "https://github.com/uhvesta/CheapHand"
  version "0.2.422"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.422/cheaphand-0.2.422-macos_arm64.tar.gz"
      sha256 "eb201285ed213eda0ebfbbfbff2fa04020c8e670f80d3ef91604a2523fcd0d6f"
    end

    on_intel do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.422/cheaphand-0.2.422-macos_x86_64.tar.gz"
      sha256 "4607774465d3a05201a05e80a1c0f0f61130eaa51a02f63ddae3275b32a076f5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.422/cheaphand-0.2.422-linux_arm64.tar.gz"
      sha256 "e20228bd6df3e7791b8df1c9a89222eeb01e5c2aac293a5de1f27fe9252d1ceb"
    end

    on_intel do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.422/cheaphand-0.2.422-linux_x86_64.tar.gz"
      sha256 "43a75dd454d251badc3f5ac668b3f8cf8971a7651bff6f939c72d2fca8a82379"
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
