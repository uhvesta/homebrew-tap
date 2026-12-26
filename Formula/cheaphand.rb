class Cheaphand < Formula
  desc "Lean coding agent for the terminal, on GitHub's Copilot SDK"
  homepage "https://github.com/uhvesta/CheapHand"
  version "0.2.93"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.93/cheaphand-0.2.93-macos_arm64.tar.gz"
      sha256 "c8603719e1e5afdf924d75ff87a604f4c0e6bcf8b80b81c213f6fd3ded62029e"
    end

    on_intel do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.93/cheaphand-0.2.93-macos_x86_64.tar.gz"
      sha256 "a6cec7df1a64920eeeb6771faceda19a187d273c2b2b75409465d01746692b11"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.93/cheaphand-0.2.93-linux_arm64.tar.gz"
      sha256 "ed503d5ed5d9635242b37335203f4555b5575083110e264d99a0a638ad647220"
    end

    on_intel do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.93/cheaphand-0.2.93-linux_x86_64.tar.gz"
      sha256 "7de9b6d6dcd39bc430ab4eaeb67bb5722706a3e78466421bc8d2a3ac658411c0"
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
