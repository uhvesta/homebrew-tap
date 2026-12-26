class Cheaphand < Formula
  desc "Lean coding agent for the terminal, on GitHub's Copilot SDK"
  homepage "https://github.com/uhvesta/CheapHand"
  version "0.2.352"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.352/cheaphand-0.2.352-macos_arm64.tar.gz"
      sha256 "d7865ffecdea201716757f48a1d676009b0b730c727b7510ed04ce94e578e793"
    end

    on_intel do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.352/cheaphand-0.2.352-macos_x86_64.tar.gz"
      sha256 "906c2c3f6970b012b04a4a9f58783238412bb2dc49496f4d8dd0625eb47c353d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.352/cheaphand-0.2.352-linux_arm64.tar.gz"
      sha256 "e30cad299646d2039463a0b62dd431e8f1dcaaa9f7e69ee841141850bc63c3a6"
    end

    on_intel do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.352/cheaphand-0.2.352-linux_x86_64.tar.gz"
      sha256 "fb3699ee5d6be062d2bbec95ed037babf47677eac918c4dcd8c07544c4c19833"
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
