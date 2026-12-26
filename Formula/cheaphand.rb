class Cheaphand < Formula
  desc "Lean coding agent for the terminal, on GitHub's Copilot SDK"
  homepage "https://github.com/uhvesta/CheapHand"
  version "0.2.173"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.173/cheaphand-0.2.173-macos_arm64.tar.gz"
      sha256 "19aa24f292146ee634b363c5ec7e5f5939eb1350f1091750510a7130be9aff9c"
    end

    on_intel do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.173/cheaphand-0.2.173-macos_x86_64.tar.gz"
      sha256 "05e1695e74012bcccc5fb7d007b65632b84f220fbdccf423db43d237e97cb0c7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.173/cheaphand-0.2.173-linux_arm64.tar.gz"
      sha256 "57d9745dc009ce3b06fc51db8d8938f170c611a90e1ff12ac3c9c1fd9d9c1a01"
    end

    on_intel do
      url "https://github.com/uhvesta/CheapHand/releases/download/v0.2.173/cheaphand-0.2.173-linux_x86_64.tar.gz"
      sha256 "635e0ea0c70be53dab9a7260f9059ee7633a6ac873da064d786960cd298bc4fa"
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
