class Cheaphand < Formula
  desc "Lean coding agent for the terminal, on GitHub's Copilot SDK"
  homepage "https://github.com/uhvesta/CheapHand"
  version "0.2.407"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.407/cheaphand-0.2.407-macos_arm64.tar.gz"
      sha256 "63df654292923ea4711cbc83117bc66631b9490f4499a74bbdb7e95435f99664"
    end

    on_intel do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.407/cheaphand-0.2.407-macos_x86_64.tar.gz"
      sha256 "d00aa3fe5eefc1acbc2fb296e6f31bd101cbcaba38a5ff18f86ce82354cdc4ad"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.407/cheaphand-0.2.407-linux_arm64.tar.gz"
      sha256 "14abae11f8edd2ff08909e2d81109a531c9478ea676ac3712b8f7671bc2fb7ac"
    end

    on_intel do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.407/cheaphand-0.2.407-linux_x86_64.tar.gz"
      sha256 "80da25ccb403c947189984c350863110c8c34ccac57ef360cae8a8c3f6fe1b50"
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
