class Cheaphand < Formula
  desc "Lean coding agent for the terminal, on GitHub's Copilot SDK"
  homepage "https://github.com/uhvesta/CheapHand"
  version "0.2.381"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.381/cheaphand-0.2.381-macos_arm64.tar.gz"
      sha256 "727a2b4b19f48670aee66d4018f196a92c745fa853d354070a94d76ab59caeb9"
    end

    on_intel do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.381/cheaphand-0.2.381-macos_x86_64.tar.gz"
      sha256 "b8d0c5c3cf0c64bf6b920fa5c8b08b365cf055d8ceb07824c5e946073eefee99"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.381/cheaphand-0.2.381-linux_arm64.tar.gz"
      sha256 "7fc4eed0866eb0d23b3eae1786ad03acdde1b01e6923ab75ddd51451ca6985a9"
    end

    on_intel do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.381/cheaphand-0.2.381-linux_x86_64.tar.gz"
      sha256 "504ca8961563a6a0382f5168593296636f477d93f3ab19c00801eaa549f578d2"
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
