class Cheaphand < Formula
  desc "Lean coding agent for the terminal, on GitHub's Copilot SDK"
  homepage "https://github.com/uhvesta/CheapHand"
  version "0.2.23"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.23/cheaphand-0.2.23-macos_arm64.tar.gz"
      sha256 "faf9cc61a7e3e95f10b9cfa3fe3953ef4d978201852914e125a205a78dfab986"
    end

    on_intel do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.23/cheaphand-0.2.23-macos_x86_64.tar.gz"
      sha256 "5fc9f8726da320b67df9e24f674f0249a5af0528e60d612d8ab23790cf0ad53c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.23/cheaphand-0.2.23-linux_arm64.tar.gz"
      sha256 "4c81fd38ee56374244bea3ce4849a31825d10b94ae841d0b8dc4d6edf63b4335"
    end

    on_intel do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.23/cheaphand-0.2.23-linux_x86_64.tar.gz"
      sha256 "99484ca3a1006dc34c8f72749d07025e8035aa3248e2c15e3739d2dfb04be130"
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
