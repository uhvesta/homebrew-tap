class Bloodcode < Formula
  desc "Blood version of the cheaphand coding agent for the terminal"
  homepage "https://github.com/uhvesta/bloodcode"
  version "0.1.31"
  license "MIT"

  on_macos do
    depends_on macos: :sequoia

    on_arm do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.31/bloodcode-0.1.31-macos_arm64.tar.gz"
      sha256 "3dcb5d8cc2f5957041db89ccaf6462b7f0391b2bf8bc0d563962988f6ead37cf"
    end

    on_intel do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.31/bloodcode-0.1.31-macos_x86_64.tar.gz"
      sha256 "4d03a493f7520ccdebcf55cdbd464f13d5ca74612cdb64e61b12d8f764482b03"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.31/bloodcode-0.1.31-linux_arm64.tar.gz"
      sha256 "57a6effc10e5bde1dc19995b7e55ac5304043a7605739b44e1c0601115d0ff85"
    end

    on_intel do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.31/bloodcode-0.1.31-linux_x86_64.tar.gz"
      sha256 "8494c83d87c77aae1a750f2d31fc542c76ce5ec307226a4f83bc1ec4c9334a0c"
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
