class Cheaphand < Formula
  desc "Lean coding agent for the terminal, on GitHub's Copilot SDK"
  homepage "https://github.com/uhvesta/CheapHand"
  version "0.2.24"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.24/cheaphand-0.2.24-macos_arm64.tar.gz"
      sha256 "c0fe77db47c11dee13a0a1af29f4d20b4c9dcd05110d3bf59a647ed28751b46b"
    end

    on_intel do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.24/cheaphand-0.2.24-macos_x86_64.tar.gz"
      sha256 "44c79f769fc8110b21da8fce5a47dba8835199105fdb29e652f1138f8c1a9eb8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.24/cheaphand-0.2.24-linux_arm64.tar.gz"
      sha256 "28ffa577373dc0ad0e26faddc9c86f54db31d76ce78fc4c2ad57c6bec5d77732"
    end

    on_intel do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.24/cheaphand-0.2.24-linux_x86_64.tar.gz"
      sha256 "bcfec4babe7ff2c41243727cb4e0492d66cf97f22ed33bc2535999dec0fa6e73"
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
