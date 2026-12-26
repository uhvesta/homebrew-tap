class Cheaphand < Formula
  desc "Lean coding agent for the terminal, on GitHub's Copilot SDK"
  homepage "https://github.com/uhvesta/CheapHand"
  version "0.2.418"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.418/cheaphand-0.2.418-macos_arm64.tar.gz"
      sha256 "c1878fcdc38e984ea8ea9c2cf14438c4c39ac69021f25fafb0bc256e5a185365"
    end

    on_intel do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.418/cheaphand-0.2.418-macos_x86_64.tar.gz"
      sha256 "775b17bb5636177bf4993274dc3595e77680094225034424086b85553d32413d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.418/cheaphand-0.2.418-linux_arm64.tar.gz"
      sha256 "58c3c0d01686028f969e23d3c244b6683f9addbf3635a1726f5880c67203619c"
    end

    on_intel do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.418/cheaphand-0.2.418-linux_x86_64.tar.gz"
      sha256 "9baab2d6d60604dc7c1c1c9f57350710b9387cfba24faba66f111385f3164211"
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
