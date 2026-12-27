class Cheaphand < Formula
  desc "Lean coding agent for the terminal, on GitHub's Copilot SDK"
  homepage "https://github.com/uhvesta/CheapHand"
  version "0.2.428"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.428/cheaphand-0.2.428-macos_arm64.tar.gz"
      sha256 "0f4b11ebc51c744a7ebfb49995e31cbe96c7e163aef657b6a611daf8a3c456ed"
    end

    on_intel do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.428/cheaphand-0.2.428-macos_x86_64.tar.gz"
      sha256 "f453a51f2edcfb1bf1fff80240b75e25f675d368936de4d013c6c731be5fef3c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.428/cheaphand-0.2.428-linux_arm64.tar.gz"
      sha256 "e7c9ba93d6a04fef55ca0f214e3ef4baa50b0a43dc8b42abb8f648d9613255d9"
    end

    on_intel do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.428/cheaphand-0.2.428-linux_x86_64.tar.gz"
      sha256 "9d4a3060cea5fd14312d7234eb58504567c379f9b4dfa820487c8dce9039fe25"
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
