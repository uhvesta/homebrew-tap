class Cheaphand < Formula
  desc "Lean coding agent for the terminal, on GitHub's Copilot SDK"
  homepage "https://github.com/uhvesta/CheapHand"
  version "0.2.14"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.14/cheaphand-0.2.14-macos_arm64.tar.gz"
      sha256 "3c9593ab22a6585affbe9570b7e2e57f8ab27d6cb25060f884539d5f4774c223"
    end

    on_intel do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.14/cheaphand-0.2.14-macos_x86_64.tar.gz"
      sha256 "42b3b955e571540da11fdf0062418d9e4baf39872bee0417f5951be3707bb080"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.14/cheaphand-0.2.14-linux_arm64.tar.gz"
      sha256 "da6617cb16156c3e8336f5fc420000bd80e2eabca1679a949fbf875493f79d73"
    end

    on_intel do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.14/cheaphand-0.2.14-linux_x86_64.tar.gz"
      sha256 "8714dd5bd9ad345d3fa4886e12bc97fbe3e412a5d4ac8f2623bbe13e342091d3"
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
