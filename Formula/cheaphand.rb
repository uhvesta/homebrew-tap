class Cheaphand < Formula
  desc "Lean coding agent for the terminal, on GitHub's Copilot SDK"
  homepage "https://github.com/uhvesta/CheapHand"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.0/cheaphand-0.2.0-macos_arm64.tar.gz"
      sha256 "8cf46329a5541a35db7e579976585b50b09778888aad051f1257fdbd60278123"
    end

    on_intel do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.0/cheaphand-0.2.0-macos_x86_64.tar.gz"
      sha256 "96827a9329f40c49dad43db088c482f5e0846ee1d159282543edf28df658bd58"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.0/cheaphand-0.2.0-linux_arm64.tar.gz"
      sha256 "9d77d52adc1b04eb6e8f9b3d1f4bf3e11a5f8892e24b836c24575489f965e227"
    end

    on_intel do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.0/cheaphand-0.2.0-linux_x86_64.tar.gz"
      sha256 "5b7b54508d2c3912f78155b1b8a72ad86171bb8c291122363f47f39a5ff3be31"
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
