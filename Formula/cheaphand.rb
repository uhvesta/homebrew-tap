class Cheaphand < Formula
  desc "Lean coding agent for the terminal, on GitHub's Copilot SDK"
  homepage "https://github.com/uhvesta/CheapHand"
  version "0.2.126"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.126/cheaphand-0.2.126-macos_arm64.tar.gz"
      sha256 "827b5736a42a6ec82f77bc28f1d233eb75427fd478acc2bae72a135d281aa395"
    end

    on_intel do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.126/cheaphand-0.2.126-macos_x86_64.tar.gz"
      sha256 "b36e9d86c51540095bfb4aa4a05bd48e15b518819d5eef38b3a27db8832b2677"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.126/cheaphand-0.2.126-linux_arm64.tar.gz"
      sha256 "f84a26297ee0fd0ae889bda9fbeb793a979f5f25c417a696e0224248b0436889"
    end

    on_intel do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.126/cheaphand-0.2.126-linux_x86_64.tar.gz"
      sha256 "1ec12375703f715b42f99dfe9bc215dc2cc060f0055bd7026cb9c33f762439e3"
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
