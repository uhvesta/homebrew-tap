class Cheaphand < Formula
  desc "Lean coding agent for the terminal, on GitHub's Copilot SDK"
  homepage "https://github.com/uhvesta/CheapHand"
  version "0.2.357"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.357/cheaphand-0.2.357-macos_arm64.tar.gz"
      sha256 "a39a9808ca2558b56ca25760ecd67d01356afa4b84082ea9dc0796e96ac1f25c"
    end

    on_intel do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.357/cheaphand-0.2.357-macos_x86_64.tar.gz"
      sha256 "b34960b45e28878a053e46f6935790b349da22f5ed28e9520f7b146daec6830e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.357/cheaphand-0.2.357-linux_arm64.tar.gz"
      sha256 "53ca5c4446247c28e00463d0e5a66521cf2af254fb796cdfe18dd381524f7239"
    end

    on_intel do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.357/cheaphand-0.2.357-linux_x86_64.tar.gz"
      sha256 "0b7b3c914298aae164b74c7d7291d06cc00cf8413951deb2e85d4fa16b780fd8"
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
