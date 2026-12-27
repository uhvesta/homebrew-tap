class Cheaphand < Formula
  desc "Lean coding agent for the terminal, on GitHub's Copilot SDK"
  homepage "https://github.com/uhvesta/CheapHand"
  version "0.2.420"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.420/cheaphand-0.2.420-macos_arm64.tar.gz"
      sha256 "fa50305d08794559f2bd4debeed114965bed90d9d238a2ac24aaba02bb8a8e24"
    end

    on_intel do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.420/cheaphand-0.2.420-macos_x86_64.tar.gz"
      sha256 "95b409e1cc2a19f9530ac7bfb6740954d946667514d556dc51b887441fd075a1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.420/cheaphand-0.2.420-linux_arm64.tar.gz"
      sha256 "730cf64b4a8b58d1007351da060945dfd22b8f5189f445356514a5f77c5a0588"
    end

    on_intel do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.420/cheaphand-0.2.420-linux_x86_64.tar.gz"
      sha256 "70518c39d92c48055ef8d46a7699774d66b545e99214a5ccc58ecfe45c1727c1"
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
