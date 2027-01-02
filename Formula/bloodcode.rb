class Bloodcode < Formula
  desc "Lean coding agent for the terminal, written in Blood"
  homepage "https://github.com/uhvesta/bloodcode"
  version "0.1.376"
  license "MIT"

  on_macos do
    depends_on macos: :sequoia

    on_arm do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.376/bloodcode-0.1.376-macos_arm64.tar.gz"
      sha256 "3c0e044f541c702019ede2659983ca7f27b2ca3d733c12d28d98d9ad9efb7ead"
    end

    on_intel do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.376/bloodcode-0.1.376-macos_x86_64.tar.gz"
      sha256 "acb29a63396f89f7a4ba2e2c4ee061b7716df93bc4d46c010461ade2b5ad8415"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.376/bloodcode-0.1.376-linux_arm64.tar.gz"
      sha256 "7134eac59d9b53eb7d61441f031c0962c628f54e33d8e7fd197c8b3e40dc505f"
    end

    on_intel do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.376/bloodcode-0.1.376-linux_x86_64.tar.gz"
      sha256 "4ffd5cc6f3048ce565da1eab0db5c49ea01307287b4cc8a32c2f1fecf9b35473"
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
