class Cheaphand < Formula
  desc "Lean coding agent for the terminal, on GitHub's Copilot SDK"
  homepage "https://github.com/uhvesta/CheapHand"
  version "0.2.297"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.297/cheaphand-0.2.297-macos_arm64.tar.gz"
      sha256 "fac4e78e7761d56bdf2f0dbe853b265c6df12c5b9c88eff38d8fd17ea018a02b"
    end

    on_intel do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.297/cheaphand-0.2.297-macos_x86_64.tar.gz"
      sha256 "34772d056df50fd7d9d4f78bd15be09c9d714010cee2805572930a89dc8d051a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.297/cheaphand-0.2.297-linux_arm64.tar.gz"
      sha256 "6bfc7d55214535c8ba9a6026bf0f48407d041c71550c05d953b40e4949413eff"
    end

    on_intel do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.297/cheaphand-0.2.297-linux_x86_64.tar.gz"
      sha256 "99ad667db73a92579d657f3d6504f6591a94f59aa3399b57b931aa16fd37285a"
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
