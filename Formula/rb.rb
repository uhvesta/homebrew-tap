class Rb < Formula
  desc "Review pull requests in the editor you already use, many checkouts at once"
  homepage "https://github.com/uhvesta/knowledge-base/tree/main/crates/rb"
  version "0.3.43"
  license "Apache-2.0"

  depends_on "git"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.43/rb-0.3.43-aarch64-apple-darwin.tar.gz"
      sha256 "3fb863b93c2371cec25cbac7bdb9e120a0e32c9fca5625a714a1fe290437dfd4"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.43/rb-0.3.43-x86_64-apple-darwin.tar.gz"
      sha256 "d7ce9afb57621089815b0060f1c4eb12e23220c99f7ec9404a1cb972f348bf42"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.43/rb-0.3.43-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7697a76e02eaa93f8618c53fa4301847d5d00865a550dbbf497f134ae4451ae6"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.43/rb-0.3.43-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "68bdd08d3b3381580ffa703b4a1e8649459cce5abb0af5793e9ef4064ce6cdff"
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
