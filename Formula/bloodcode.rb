class Bloodcode < Formula
  desc "Lean coding agent for the terminal, written in Blood"
  homepage "https://github.com/uhvesta/bloodcode"
  version "0.1.213"
  license "MIT"

  on_macos do
    depends_on macos: :sequoia

    on_arm do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.213/bloodcode-0.1.213-macos_arm64.tar.gz"
      sha256 "62a6bd9c118dffc1e6ccdb33385dd50906c90332b8fe870f1885a7da015a8b4a"
    end

    on_intel do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.213/bloodcode-0.1.213-macos_x86_64.tar.gz"
      sha256 "22cfbcb06c0bcfb9480b03c9e52f88b06aa588ce4ee858a20b4d739652e94e8d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.213/bloodcode-0.1.213-linux_arm64.tar.gz"
      sha256 "ac5524a0f465f8787c85b3e938880c5734d3c6cfc7073525f80d5afa8bd4b245"
    end

    on_intel do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.213/bloodcode-0.1.213-linux_x86_64.tar.gz"
      sha256 "7867270d87f8daaa18ea06640f56238277214a81a34aa7f2f6a9981fdb94ed49"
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
