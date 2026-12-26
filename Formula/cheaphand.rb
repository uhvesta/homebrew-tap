class Cheaphand < Formula
  desc "Lean coding agent for the terminal, on GitHub's Copilot SDK"
  homepage "https://github.com/uhvesta/CheapHand"
  version "0.2.16"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.16/cheaphand-0.2.16-macos_arm64.tar.gz"
      sha256 "4772e6ce4f7e8641e197cc162be605a0eb47e167c28ccdaa1555435db42b7fca"
    end

    on_intel do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.16/cheaphand-0.2.16-macos_x86_64.tar.gz"
      sha256 "bc014e4af94654b25d71d997516bde9cee5233c746775422a95fd225be909fbc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.16/cheaphand-0.2.16-linux_arm64.tar.gz"
      sha256 "1a6c634a9f2199c41773e06fe90eacf33e6e3607011bd0ef9ac920204cbe9f9b"
    end

    on_intel do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.16/cheaphand-0.2.16-linux_x86_64.tar.gz"
      sha256 "60e2d252d472072e9413c1bf006a5e416fe87ac6e0d1fe1cab6b28eb766f5148"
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
