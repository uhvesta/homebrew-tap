class Bloodcode < Formula
  desc "Lean coding agent for the terminal, written in Blood"
  homepage "https://github.com/uhvesta/bloodcode"
  version "0.1.363"
  license "MIT"

  on_macos do
    depends_on macos: :sequoia

    on_arm do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.363/bloodcode-0.1.363-macos_arm64.tar.gz"
      sha256 "fecf6a1a26547f9022ec4e4a2587773f236e831232e4c768886582aa1075a79c"
    end

    on_intel do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.363/bloodcode-0.1.363-macos_x86_64.tar.gz"
      sha256 "bcc60f4f2620b9ee89c83852fa16a36e007328690a4d968abebc4ad2c3422396"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.363/bloodcode-0.1.363-linux_arm64.tar.gz"
      sha256 "01ca33f7001c61d2f5db0d8d6f00d19072b7dca381981ed5f97272cb963456a0"
    end

    on_intel do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.363/bloodcode-0.1.363-linux_x86_64.tar.gz"
      sha256 "b683391ad421552b47c1f848ecbeff4ba8e8192155aebaf308a8a32b0a42a5f8"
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
