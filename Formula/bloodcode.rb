class Bloodcode < Formula
  desc "Lean coding agent for the terminal, written in Blood"
  homepage "https://github.com/uhvesta/bloodcode"
  version "0.1.316"
  license "MIT"

  on_macos do
    depends_on macos: :sequoia

    on_arm do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.316/bloodcode-0.1.316-macos_arm64.tar.gz"
      sha256 "c176755e1d587f98f2d8700e78e6e01ea4af26abba0b251da3375df47afe85f2"
    end

    on_intel do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.316/bloodcode-0.1.316-macos_x86_64.tar.gz"
      sha256 "4ec30d3be233c6d8ff28ed64115b5f4eff519eb2da150ea66b032ed06703d274"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.316/bloodcode-0.1.316-linux_arm64.tar.gz"
      sha256 "0ef4407fd4a333976f866ecb6f6f912991e26f1d84de83fdcc3e6102c770b7aa"
    end

    on_intel do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.316/bloodcode-0.1.316-linux_x86_64.tar.gz"
      sha256 "890d4f289969f91ef8332b623f452819b199445c584b49633aad463b0ecd0982"
    end
  end

  def install
    bin.install "bloodcode"
    pkgshare.install "grammars"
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
