class Cheaphand < Formula
  desc "Lean coding agent for the terminal, on GitHub's Copilot SDK"
  homepage "https://github.com/uhvesta/CheapHand"
  version "0.2.415"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.415/cheaphand-0.2.415-macos_arm64.tar.gz"
      sha256 "d02ad586a031a31ec6faa69c8f08b00f3e28caede74f949c5bef8ea65b497612"
    end

    on_intel do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.415/cheaphand-0.2.415-macos_x86_64.tar.gz"
      sha256 "12bb3aa17d98bb8ba72f5a355452e8cf4e103e3717e78725d277612c4d64a795"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.415/cheaphand-0.2.415-linux_arm64.tar.gz"
      sha256 "74639ece514e71cd0509ef4a20d4e0c6950314be67049165c5e04ffa663dc4ae"
    end

    on_intel do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.415/cheaphand-0.2.415-linux_x86_64.tar.gz"
      sha256 "b33a95d714a792e958761b645f2dc4239e9619fb1f6393aaf5d845dfc9e2ce1d"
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
