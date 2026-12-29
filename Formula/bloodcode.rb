class Bloodcode < Formula
  desc "Lean coding agent for the terminal, written in Blood"
  homepage "https://github.com/uhvesta/bloodcode"
  version "0.1.311"
  license "MIT"

  on_macos do
    depends_on macos: :sequoia

    on_arm do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.311/bloodcode-0.1.311-macos_arm64.tar.gz"
      sha256 "d60aa5457c3a63563f8a304ad2a2c5b9e2db57cad9971679d61ddd964abbdbdb"
    end

    on_intel do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.311/bloodcode-0.1.311-macos_x86_64.tar.gz"
      sha256 "777eb2eeebb0b3f86a29e5d3c7aed5f3b5752e7903622de03ca4e3e534dbda68"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.311/bloodcode-0.1.311-linux_arm64.tar.gz"
      sha256 "775efd35bd707f64146875ae4421c6730bce4b50190b4d34ac962bc3753b886a"
    end

    on_intel do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.311/bloodcode-0.1.311-linux_x86_64.tar.gz"
      sha256 "a3f62f19fe99e96dae4034a5a6207e999d131bf500c6990c10e64f361396d8c3"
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
