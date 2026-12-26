class Rb < Formula
  desc "Review pull requests in the editor you already use, many checkouts at once"
  homepage "https://github.com/uhvesta/knowledge-base/tree/main/crates/rb"
  version "0.3.56"
  license "Apache-2.0"

  depends_on "git"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.56/rb-0.3.56-aarch64-apple-darwin.tar.gz"
      sha256 "fd518f22eba90c35640a6835110f464366b53e62b1fb7327a8f6cb1a0f5156a8"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.56/rb-0.3.56-x86_64-apple-darwin.tar.gz"
      sha256 "9c87ded2d5ccbbe86ce92ff7c8c8091c19f6bc53ef3442591602af6361e17f77"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.56/rb-0.3.56-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "bc4f155ae32d73d2de667ecb613399fe996eb022bb20ce0360328a59e629c3c2"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.56/rb-0.3.56-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6f149ac0738c00a031d771704f804a90563892927f5786855f1993518b4d084e"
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
