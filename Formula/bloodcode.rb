class Bloodcode < Formula
  desc "Lean coding agent for the terminal, written in Blood"
  homepage "https://github.com/uhvesta/bloodcode"
  version "0.1.45"
  license "MIT"

  on_macos do
    depends_on macos: :sequoia

    on_arm do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.45/bloodcode-0.1.45-macos_arm64.tar.gz"
      sha256 "6f4cfe0aecc52613d993bda6700113c3f48eaac518b988aa2545527b1b6ed177"
    end

    on_intel do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.45/bloodcode-0.1.45-macos_x86_64.tar.gz"
      sha256 "256ed251abeef74bbae4d6fce54dfa1b2cf9df183fb1139cd25f8a481398bb82"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.45/bloodcode-0.1.45-linux_arm64.tar.gz"
      sha256 "5cac93f9d0d7fb22eb5e78eff194490d36b36197a91fb4528559becdef594ee3"
    end

    on_intel do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.45/bloodcode-0.1.45-linux_x86_64.tar.gz"
      sha256 "83bd2eb29d52d0bbda68b6d15a58df74bd0318e0fa7a661e9e0fc6dcd0c66a93"
    end
  end

  def install
    bin.install "bloodcode"
    prefix.install "LICENSE-APACHE.txt", "LICENSES-OF-BLOOD.txt", "THIRD-PARTY-NOTICES.md"
    generate_completions_from_executable(bin/"bloodcode", "completions")
  end

  def caveats
    <<~EOS
      It keeps what it has in ~/.bloodcode. If you have the Rust app it was ported from, cheaphand,
      the first start takes over its settings and its Copilot runtime, and changes nothing there.
      Otherwise it offers to fetch the runtime (about 250 MB).
      After an upgrade, run:
        bloodcode setup
    EOS
  end

  test do
    assert_match "bloodcode #{version}", shell_output("#{bin}/bloodcode --version")
  end
end
