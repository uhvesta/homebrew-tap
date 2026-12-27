class Bloodcode < Formula
  desc "Blood version of the cheaphand coding agent for the terminal"
  homepage "https://github.com/uhvesta/bloodcode"
  version "0.1.27"
  license "MIT"

  on_macos do
    depends_on macos: :sequoia

    on_arm do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.27/bloodcode-0.1.27-macos_arm64.tar.gz"
      sha256 "376eafe5293ba66b2a32c04b189dd58ba0596b54001c53f41765d02c1433fc81"
    end

    on_intel do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.27/bloodcode-0.1.27-macos_x86_64.tar.gz"
      sha256 "d53038a655397d4595a8ea4d5713e70c412ddffc5022c1a025b709bc9f169b47"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.27/bloodcode-0.1.27-linux_arm64.tar.gz"
      sha256 "0d5b189597084f9f55dbfcffd532a523dca60c1d24d63cecbddbdf8210de327f"
    end

    on_intel do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.27/bloodcode-0.1.27-linux_x86_64.tar.gz"
      sha256 "b8fc8ae3bb10812a57299df6c0361445966914ab922d7bb76370d7bae5b6b80f"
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
