class Cheaphand < Formula
  desc "Lean coding agent for the terminal, on GitHub's Copilot SDK"
  homepage "https://github.com/uhvesta/CheapHand"
  version "0.2.319"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.319/cheaphand-0.2.319-macos_arm64.tar.gz"
      sha256 "cf9dfc287d5c43f107d5587a10eb2badaa33c7de6c672b39d172a18c503040e6"
    end

    on_intel do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.319/cheaphand-0.2.319-macos_x86_64.tar.gz"
      sha256 "3fb31f6eccd79306ecba050adfc92375c2858bf41715dedcd2aeaa893c037510"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.319/cheaphand-0.2.319-linux_arm64.tar.gz"
      sha256 "39a7f978cc6e77e5c68220fc2876d40ad1a1fb47f54cf8ec59b83593b5daf2be"
    end

    on_intel do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.319/cheaphand-0.2.319-linux_x86_64.tar.gz"
      sha256 "0ad38284c8442f630c8c45ded7647eb28bfe9e308f717fd67c4eecfe4c1abe7d"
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
