class Cheaphand < Formula
  desc "Lean coding agent for the terminal, on GitHub's Copilot SDK"
  homepage "https://github.com/uhvesta/CheapHand"
  version "0.2.172"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.172/cheaphand-0.2.172-macos_arm64.tar.gz"
      sha256 "a507027a775c5e52b612107255515186ec8306e77bec9ba3a7f3e0d7d9c7f062"
    end

    on_intel do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.172/cheaphand-0.2.172-macos_x86_64.tar.gz"
      sha256 "6dbd860a74794ec0a70350e4747b1c0999d1b79d4ab6aa9065c5919cce3e0816"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.172/cheaphand-0.2.172-linux_arm64.tar.gz"
      sha256 "48d42ce957da0c8269f83d59de66a34ac05c000798b7169d770d6e39f3cd096d"
    end

    on_intel do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.172/cheaphand-0.2.172-linux_x86_64.tar.gz"
      sha256 "a6f975b18aa5d6bc87cdfa361e3ab69271e2f479086483869d8f130473d03d52"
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
