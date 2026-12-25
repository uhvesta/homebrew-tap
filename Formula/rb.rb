class Rb < Formula
  desc "Review pull requests in the editor you already use, many checkouts at once"
  homepage "https://github.com/uhvesta/knowledge-base/tree/main/crates/rb"
  version "0.3.51"
  license "Apache-2.0"

  depends_on "git"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.51/rb-0.3.51-aarch64-apple-darwin.tar.gz"
      sha256 "a15adf416d3ecf16338a98c73df8f1a0e4194f7daae05f9e11f3d87cd94d763f"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.51/rb-0.3.51-x86_64-apple-darwin.tar.gz"
      sha256 "2509126808f8bfda6ebb57e3bf93d2e11ba87f173fb640ff293e2da2b2570a96"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.51/rb-0.3.51-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "fe4d6604e6aa677fcb52b40f8144fe44e4196023737bf05be8fb6469865b3507"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.51/rb-0.3.51-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "303de531cca7ed05d4d4f28f21c84affbadad55d9e48d7d864809d03029952f8"
    end
  end

  def install
    bin.install "rb"
  end

  def caveats
    <<~EOS
      To set rb up in VS Code, Neovim and your coding agents, run:
        rb install
      Run it again after an upgrade, so the editors match rb.
    EOS
  end

  test do
    assert_match "rb #{version}", shell_output("#{bin}/rb --version")
  end
end
