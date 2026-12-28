class Bloodcode < Formula
  desc "Lean coding agent for the terminal, written in Blood"
  homepage "https://github.com/uhvesta/bloodcode"
  version "0.1.86"
  license "MIT"

  on_macos do
    depends_on macos: :sequoia

    on_arm do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.86/bloodcode-0.1.86-macos_arm64.tar.gz"
      sha256 "c37b3bea7e4f2090f7aa4c72caf172bb980ae28ff7305f75abc3bae905abaf13"
    end

    on_intel do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.86/bloodcode-0.1.86-macos_x86_64.tar.gz"
      sha256 "007b1a1a79dba558afa9ee0be1ad87b1e5a237b1fe55ae32f14e53649906e173"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.86/bloodcode-0.1.86-linux_arm64.tar.gz"
      sha256 "041e2c7f60e3417c160d117ab2f38a5551c2f7ca3a14503e1ffa66ed065e8818"
    end

    on_intel do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.86/bloodcode-0.1.86-linux_x86_64.tar.gz"
      sha256 "119fa8da1bd01ef9aa93af503f03a2d146f9cb2a12bc0a66baf6075dcb8aeddf"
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
