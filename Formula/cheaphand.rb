class Cheaphand < Formula
  desc "Lean coding agent for the terminal, on GitHub's Copilot SDK"
  homepage "https://github.com/uhvesta/CheapHand"
  version "0.2.380"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.380/cheaphand-0.2.380-macos_arm64.tar.gz"
      sha256 "37cde320775191425b4ed51b02a9cfc6c148fd9dbd913783d397902ea3c61d78"
    end

    on_intel do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.380/cheaphand-0.2.380-macos_x86_64.tar.gz"
      sha256 "4a3c3b5ac0b793ec743228fca14eafd21abb6692d8893488eac2bfee537c8c26"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.380/cheaphand-0.2.380-linux_arm64.tar.gz"
      sha256 "8c5e5c33400c0310337aace66a99b1b656f0bf3a44ed5dcf9f2cb512d2256aa5"
    end

    on_intel do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.380/cheaphand-0.2.380-linux_x86_64.tar.gz"
      sha256 "4ce4805010d358caa6c82d9f026d9197a7880d683459c44bcef92dbd846dd4fd"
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
