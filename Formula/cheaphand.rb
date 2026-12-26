class Cheaphand < Formula
  desc "Lean coding agent for the terminal, on GitHub's Copilot SDK"
  homepage "https://github.com/uhvesta/CheapHand"
  version "0.2.287"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.287/cheaphand-0.2.287-macos_arm64.tar.gz"
      sha256 "a1d1494e4bbbad2c69b2a98901e021d84aa137b7fba3fbb7c72c7145755ca94c"
    end

    on_intel do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.287/cheaphand-0.2.287-macos_x86_64.tar.gz"
      sha256 "cf6f25f9bb31c38bc48810d294396b3df810cee3eee9834256707f8dbba3101b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.287/cheaphand-0.2.287-linux_arm64.tar.gz"
      sha256 "30939c5061d736edca7d2fe8edffa2ce01c5e5142049b982aba906095a3d0840"
    end

    on_intel do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.287/cheaphand-0.2.287-linux_x86_64.tar.gz"
      sha256 "8ea7e6978cdf1cef3ff7019dff01ae9f52d6ab979929b8adaa52155256f1ce9e"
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
