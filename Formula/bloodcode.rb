class Bloodcode < Formula
  desc "Lean coding agent for the terminal, written in Blood"
  homepage "https://github.com/uhvesta/bloodcode"
  version "0.1.237"
  license "MIT"

  on_macos do
    depends_on macos: :sequoia

    on_arm do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.237/bloodcode-0.1.237-macos_arm64.tar.gz"
      sha256 "426d9c4360b6fa81e29a6cefd09e8ed4804b2e0c8142bd67741931f3a8675101"
    end

    on_intel do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.237/bloodcode-0.1.237-macos_x86_64.tar.gz"
      sha256 "6e3bb7afb16c1a5ac8ffb984bb1abf56842c4733360d4760f8e6f24c8bd8b66b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.237/bloodcode-0.1.237-linux_arm64.tar.gz"
      sha256 "16e2540b6c4d34f9a8809fa44f32ae292c6955b70351e6322f156848c14fdbb1"
    end

    on_intel do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.237/bloodcode-0.1.237-linux_x86_64.tar.gz"
      sha256 "88b1d2a6d06540792021908eac7f4261fa77f752dfab03c85599fd57e59603f5"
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
