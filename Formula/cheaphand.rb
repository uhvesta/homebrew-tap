class Cheaphand < Formula
  desc "Lean coding agent for the terminal, on GitHub's Copilot SDK"
  homepage "https://github.com/uhvesta/CheapHand"
  version "0.2.288"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.288/cheaphand-0.2.288-macos_arm64.tar.gz"
      sha256 "03928d09a3e1705298308440e294426f831ff108e72e25ab1cdff9c86b68250a"
    end

    on_intel do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.288/cheaphand-0.2.288-macos_x86_64.tar.gz"
      sha256 "a9c6c785e99e0e255872a1d7237850af022b219382c7b6eb1d4097cfa2537799"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.288/cheaphand-0.2.288-linux_arm64.tar.gz"
      sha256 "5e53500bc8f1f3aac8b4e812436b1b9f66fbc7e4ea3fd68fad2d815e2c9fb506"
    end

    on_intel do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.288/cheaphand-0.2.288-linux_x86_64.tar.gz"
      sha256 "7d2bf01ea776ee3bc2ae0da67a45da3feece4232759ac2f152fe9898af3a2c30"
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
