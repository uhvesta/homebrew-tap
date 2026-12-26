class Cheaphand < Formula
  desc "Lean coding agent for the terminal, on GitHub's Copilot SDK"
  homepage "https://github.com/uhvesta/CheapHand"
  version "0.2.113"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.113/cheaphand-0.2.113-macos_arm64.tar.gz"
      sha256 "5ff37c012973023c39663cc1a06545721f34dc784283240395de1cbc999ad0e2"
    end

    on_intel do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.113/cheaphand-0.2.113-macos_x86_64.tar.gz"
      sha256 "530a03cf8f06e69baa702cfecfbe84943dfcdaebcc0830e058473fc62960bc0f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.113/cheaphand-0.2.113-linux_arm64.tar.gz"
      sha256 "09522356ed0761558072d0c9253e89c711556a973a388115b282a9b36db0407a"
    end

    on_intel do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.113/cheaphand-0.2.113-linux_x86_64.tar.gz"
      sha256 "a9b78dfe842971e5cb998cd4cd8b2737516aee08d2d36091ab4ab0cb42428dc7"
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
