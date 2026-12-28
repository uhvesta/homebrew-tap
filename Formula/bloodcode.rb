class Bloodcode < Formula
  desc "Blood version of the cheaphand coding agent for the terminal"
  homepage "https://github.com/uhvesta/bloodcode"
  version "0.1.28"
  license "MIT"

  on_macos do
    depends_on macos: :sequoia

    on_arm do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.28/bloodcode-0.1.28-macos_arm64.tar.gz"
      sha256 "3dcebf5556d817a00538dd57bbcccc30a8a25c19e827b7bc0c6b3ce877c1d225"
    end

    on_intel do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.28/bloodcode-0.1.28-macos_x86_64.tar.gz"
      sha256 "5f556b2e6e5ed290a4f2d4a6398decacd49d483d4f78f401121b7762a68d35c2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.28/bloodcode-0.1.28-linux_arm64.tar.gz"
      sha256 "db4cffebcbbd5223c7f0cc4a4cb203a653a644b3515fa726eb66db537c697df4"
    end

    on_intel do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.28/bloodcode-0.1.28-linux_x86_64.tar.gz"
      sha256 "cb887d4908e21de91a4b06855a54ed78950524c39d61b5a2bed2f461089d6a74"
    end
  end

  def install
    bin.install "bloodcode"
    prefix.install "LICENSE-APACHE.txt", "LICENSES-OF-BLOOD.txt", "THIRD-PARTY-NOTICES.md"
    generate_completions_from_executable(bin/"bloodcode", "completions")
  end

  def caveats
    <<~EOS
      It keeps what it has in ~/.bloodcode, beside the Rust app's ~/.cheaphand. If you have that one,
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
