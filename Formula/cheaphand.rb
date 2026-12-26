class Cheaphand < Formula
  desc "Lean coding agent for the terminal, on GitHub's Copilot SDK"
  homepage "https://github.com/uhvesta/CheapHand"
  version "0.2.344"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.344/cheaphand-0.2.344-macos_arm64.tar.gz"
      sha256 "99f2eaf0271ac226d77d466bb8fde89f8f2f25ea1ac58770c52817439e7d45e6"
    end

    on_intel do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.344/cheaphand-0.2.344-macos_x86_64.tar.gz"
      sha256 "2e416cc065201f74eae20e223675f444692d7e4c51bd4150c7bcc298bc112fc2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.344/cheaphand-0.2.344-linux_arm64.tar.gz"
      sha256 "734c3d171b5965ada3a3bdd36e4a8c434119db5b18a91ba979f454cd0d815934"
    end

    on_intel do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.344/cheaphand-0.2.344-linux_x86_64.tar.gz"
      sha256 "e9e8897c88aa3503e2be396b3bb1fc242b22285e699d1d7dd58203ecd86abdef"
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
