class Cheaphand < Formula
  desc "Lean coding agent for the terminal, on GitHub's Copilot SDK"
  homepage "https://github.com/uhvesta/CheapHand"
  version "0.2.20"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.20/cheaphand-0.2.20-macos_arm64.tar.gz"
      sha256 "6b6aca5ea6c77fe4919e70d388d47a3b150e8d89e116ef16e1255a8393d81c7b"
    end

    on_intel do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.20/cheaphand-0.2.20-macos_x86_64.tar.gz"
      sha256 "2b087447af9433a0bf5c7021ba48e872e2afc3119b540dbec4d1340b8d120d6e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.20/cheaphand-0.2.20-linux_arm64.tar.gz"
      sha256 "a156bae0415ad3a1efac21406b6eefa37dc24823b4ae44f60166e986f4af10d1"
    end

    on_intel do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.20/cheaphand-0.2.20-linux_x86_64.tar.gz"
      sha256 "52a9fccdd0e324d1308fa97d6b679c4d71c5d9d833daae0b2bca6ff6393311c4"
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
