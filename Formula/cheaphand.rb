class Cheaphand < Formula
  desc "Lean coding agent for the terminal, on GitHub's Copilot SDK"
  homepage "https://github.com/uhvesta/CheapHand"
  version "0.2.423"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.423/cheaphand-0.2.423-macos_arm64.tar.gz"
      sha256 "92de29e552a41537477490679f95ec7528f72c7721c8b8881a2d081f8af93f3a"
    end

    on_intel do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.423/cheaphand-0.2.423-macos_x86_64.tar.gz"
      sha256 "37c6b6f6a72a430eb2ad3d454dc4ac192693df126622a6e97f4d0c330a4f0642"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.423/cheaphand-0.2.423-linux_arm64.tar.gz"
      sha256 "1ef5222d6b38e4e939d25d3002893c98e0ebfd2398b2c03545fa34ce0f3d5cc3"
    end

    on_intel do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.423/cheaphand-0.2.423-linux_x86_64.tar.gz"
      sha256 "741b9e772f3123b29678a2fceddabd87d089c4dd4169cd01a1ea053b808d55ee"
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
