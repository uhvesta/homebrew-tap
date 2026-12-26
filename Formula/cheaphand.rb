class Cheaphand < Formula
  desc "Lean coding agent for the terminal, on GitHub's Copilot SDK"
  homepage "https://github.com/uhvesta/CheapHand"
  version "0.2.109"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.109/cheaphand-0.2.109-macos_arm64.tar.gz"
      sha256 "fe5bd86d86c3f859e902af4c5b7a0fd645be0a01eb6472cd619c195c29ce8138"
    end

    on_intel do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.109/cheaphand-0.2.109-macos_x86_64.tar.gz"
      sha256 "2b2b9a81f593c7d897cb17ab6080bf95e30e551786407a7193fcbde27d45898c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.109/cheaphand-0.2.109-linux_arm64.tar.gz"
      sha256 "60484841d589d096402214334b1159bb96c19639ac9d2754ec4f8c03d9228f9f"
    end

    on_intel do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.109/cheaphand-0.2.109-linux_x86_64.tar.gz"
      sha256 "454dcd7888ada283daadaf241ce1f2925fe1b96be5fcd30a1c63e2bcf89b8193"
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
