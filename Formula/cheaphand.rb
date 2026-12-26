class Cheaphand < Formula
  desc "Lean coding agent for the terminal, on GitHub's Copilot SDK"
  homepage "https://github.com/uhvesta/CheapHand"
  version "0.2.167"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.167/cheaphand-0.2.167-macos_arm64.tar.gz"
      sha256 "dd7b88d1c0e2045583ad07de113a7cca2ceae085f4272c1e72c72f2cdef18521"
    end

    on_intel do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.167/cheaphand-0.2.167-macos_x86_64.tar.gz"
      sha256 "3bb64dd792aebd0577a3c4fd9cb780b56cbd9fc4b330f35adec9f4bf06337408"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.167/cheaphand-0.2.167-linux_arm64.tar.gz"
      sha256 "9effd2ed34d7989c1d4e15b0d109730fe7966658cb645854281aaac2fdde90e0"
    end

    on_intel do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.167/cheaphand-0.2.167-linux_x86_64.tar.gz"
      sha256 "316c3cd709e8a2e1688b81a16c66573b90c174013a37de190d7bbb41311aae71"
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
