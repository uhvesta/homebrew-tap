class Cheaphand < Formula
  desc "Lean coding agent for the terminal, on GitHub's Copilot SDK"
  homepage "https://github.com/uhvesta/CheapHand"
  version "0.2.337"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.337/cheaphand-0.2.337-macos_arm64.tar.gz"
      sha256 "ca8b0bb6091107da30a763a9207ad356c853026cca9ec252146bb4f2676851e8"
    end

    on_intel do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.337/cheaphand-0.2.337-macos_x86_64.tar.gz"
      sha256 "52abdc0f1ea3036e664d32cedcfff9d2bfbfc39c73721a6f3dc8609e9ad34729"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.337/cheaphand-0.2.337-linux_arm64.tar.gz"
      sha256 "38587925afb65ea293e502bc7cb1b55453fdbaa43b393d80a7e2da931b6f7896"
    end

    on_intel do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.337/cheaphand-0.2.337-linux_x86_64.tar.gz"
      sha256 "cfd17cb4db14983c33b9dfb12800a4aabc9c6d34f526b580971bf01abd2d9014"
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
