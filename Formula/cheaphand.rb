class Cheaphand < Formula
  desc "Lean coding agent for the terminal, on GitHub's Copilot SDK"
  homepage "https://github.com/uhvesta/CheapHand"
  version "0.2.294"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.294/cheaphand-0.2.294-macos_arm64.tar.gz"
      sha256 "880a5d4a6f8628961526ef20c86e23d30694a7e390fbb0cd0f7a4720dda019ee"
    end

    on_intel do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.294/cheaphand-0.2.294-macos_x86_64.tar.gz"
      sha256 "a580ca2a24ef44d6ef62d1432b88687476f5817f4e86f548426d6b9e8bb62778"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.294/cheaphand-0.2.294-linux_arm64.tar.gz"
      sha256 "689c272acace8e506f2227894c579ad8b58c27fa1ab6f4ec014d398317e35863"
    end

    on_intel do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.294/cheaphand-0.2.294-linux_x86_64.tar.gz"
      sha256 "f9ed2587434b1be007c7227921a05cc3ebe8a5dff69ac92737527895cec2f9eb"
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
