class Cheaphand < Formula
  desc "Lean coding agent for the terminal, on GitHub's Copilot SDK"
  homepage "https://github.com/uhvesta/CheapHand"
  version "0.2.25"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.25/cheaphand-0.2.25-macos_arm64.tar.gz"
      sha256 "3e19de1557be075ee62a997881dcee61b10bf98d30b0590d586d0320ce8ff909"
    end

    on_intel do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.25/cheaphand-0.2.25-macos_x86_64.tar.gz"
      sha256 "ec8c9ffc335b4ca252cc114dce32e864062ddc134a35bf8bc969f86eb6da3b2b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.25/cheaphand-0.2.25-linux_arm64.tar.gz"
      sha256 "72eca76d4ff8306414e82703cc90cbd6b46d4951152eceada529e26c8a269411"
    end

    on_intel do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.25/cheaphand-0.2.25-linux_x86_64.tar.gz"
      sha256 "b3eb8d8b2ebe940540517d176b3ccb786c8af3cb444d68b2a162568620a7f998"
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
