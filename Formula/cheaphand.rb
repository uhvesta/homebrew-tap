class Cheaphand < Formula
  desc "Lean coding agent for the terminal, on GitHub's Copilot SDK"
  homepage "https://github.com/uhvesta/CheapHand"
  version "0.2.394"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.394/cheaphand-0.2.394-macos_arm64.tar.gz"
      sha256 "10d728c4fac42f44931b6d3fb1726aad5a2371f3e99efd120be63d1b76cd0cb1"
    end

    on_intel do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.394/cheaphand-0.2.394-macos_x86_64.tar.gz"
      sha256 "12c392b1e1e144d8f6526fd95c07b7fdc649eb8862b8b865303ef310a81fdf95"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.394/cheaphand-0.2.394-linux_arm64.tar.gz"
      sha256 "b65f8435342de2c726e31cd46d1099b42b60807d3919112a594023ffac0ff2bf"
    end

    on_intel do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.394/cheaphand-0.2.394-linux_x86_64.tar.gz"
      sha256 "19a9beedaccdb2278971baa5b0bbd04a69dcd2b01b27795d5041ef622165db12"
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
