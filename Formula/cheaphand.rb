class Cheaphand < Formula
  desc "Lean coding agent for the terminal, on GitHub's Copilot SDK"
  homepage "https://github.com/uhvesta/CheapHand"
  version "0.2.325"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.325/cheaphand-0.2.325-macos_arm64.tar.gz"
      sha256 "f8928a56864a5af2ea923f8b42b3070e11a9b7133dfbebcb7c7f7e5c9790db4b"
    end

    on_intel do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.325/cheaphand-0.2.325-macos_x86_64.tar.gz"
      sha256 "bf36c184562a14b1bfd74a65d98e5abaa323fc09e976718cc678bae0db0e9861"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.325/cheaphand-0.2.325-linux_arm64.tar.gz"
      sha256 "c46c4f2f8476366799a97abcab36bf0a9ce643111c3006a1577ee219fa50dd64"
    end

    on_intel do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.325/cheaphand-0.2.325-linux_x86_64.tar.gz"
      sha256 "4702a39478705cacd9d41b97176afa24ef976e35157d13de25271ac63707cd7d"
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
