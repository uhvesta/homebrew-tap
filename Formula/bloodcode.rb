class Bloodcode < Formula
  desc "Lean coding agent for the terminal, written in Blood"
  homepage "https://github.com/uhvesta/bloodcode"
  version "0.1.318"
  license "MIT"

  on_macos do
    depends_on macos: :sequoia

    on_arm do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.318/bloodcode-0.1.318-macos_arm64.tar.gz"
      sha256 "42ebffcf6f7bdd791a8e3d4fe341ebbf3ad8549ee897e0f4e51facb4dcfbd72f"
    end

    on_intel do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.318/bloodcode-0.1.318-macos_x86_64.tar.gz"
      sha256 "3abd824ddc7b45c86b3e7481bf1c7362014ec7edc01d74e443580205a420bc8c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.318/bloodcode-0.1.318-linux_arm64.tar.gz"
      sha256 "6939abda5db41b82782acccb4c9a6d057921fc114bd7960026174126394aa074"
    end

    on_intel do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.318/bloodcode-0.1.318-linux_x86_64.tar.gz"
      sha256 "8d2b0be7a02ea5b97d56b1e13ae0f2abe48dd43dc07d7974610f6ae89011cec0"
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
