class Cheaphand < Formula
  desc "Lean coding agent for the terminal, on GitHub's Copilot SDK"
  homepage "https://github.com/uhvesta/CheapHand"
  version "0.2.100"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.100/cheaphand-0.2.100-macos_arm64.tar.gz"
      sha256 "59518b8a24cf5cf93338a449815e79f75a3f80bb9db7e3f872ebfedd860eff96"
    end

    on_intel do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.100/cheaphand-0.2.100-macos_x86_64.tar.gz"
      sha256 "95fb6136623a2ae1143369428decfbc8d09f0e5ad47240309413f37f3f5112d2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.100/cheaphand-0.2.100-linux_arm64.tar.gz"
      sha256 "887dd9d71013e90d1277301e4eee18460166b2db6d3c4993a239f4104f7faf01"
    end

    on_intel do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.100/cheaphand-0.2.100-linux_x86_64.tar.gz"
      sha256 "546a94c150f34b994387b2bdea39d7e9a27a7e58ba32ba2300eb9575b7457d6a"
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
