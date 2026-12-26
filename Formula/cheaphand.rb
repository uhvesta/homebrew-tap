class Cheaphand < Formula
  desc "Lean coding agent for the terminal, on GitHub's Copilot SDK"
  homepage "https://github.com/uhvesta/CheapHand"
  version "0.2.286"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.286/cheaphand-0.2.286-macos_arm64.tar.gz"
      sha256 "882a7e0ddf15af7af09a33cdb7165236865c90fba1152ebdf5173758e61156b3"
    end

    on_intel do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.286/cheaphand-0.2.286-macos_x86_64.tar.gz"
      sha256 "e2b45e12210e72340aef70258536241c4e371771698f0f9dabee8ca7a52813e2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.286/cheaphand-0.2.286-linux_arm64.tar.gz"
      sha256 "26a37c5d036981aa36a2c1a1a7d45ffa40c39330fef0c33acfeaed545d1bbb4f"
    end

    on_intel do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.286/cheaphand-0.2.286-linux_x86_64.tar.gz"
      sha256 "fca41c52369f12de558a7f03a419cf7ef3750df3ab5fedd75b1ee5e32eece769"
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
