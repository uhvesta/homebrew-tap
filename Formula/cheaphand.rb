class Cheaphand < Formula
  desc "Lean coding agent for the terminal, on GitHub's Copilot SDK"
  homepage "https://github.com/uhvesta/CheapHand"
  version "0.2.409"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.409/cheaphand-0.2.409-macos_arm64.tar.gz"
      sha256 "a2e720d0ae494c3c81e9f2746bf95ee1b679739affff3ab43ee01b63f1487d23"
    end

    on_intel do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.409/cheaphand-0.2.409-macos_x86_64.tar.gz"
      sha256 "4cf02eb18996e1a77276c5dbbbe5050ca2d4d48ec96b46cd2494edfbd1fb8f07"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.409/cheaphand-0.2.409-linux_arm64.tar.gz"
      sha256 "4f2a8662fb8a3c17553a6bfcd960540123fe846e1d41d7e22f788bb15c289fdf"
    end

    on_intel do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.409/cheaphand-0.2.409-linux_x86_64.tar.gz"
      sha256 "6d4fa88a3ccb009f4014eb202adf4436c5ded2585e28ca99de2679ab307a5dd1"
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
