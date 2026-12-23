class Rb < Formula
  desc "Review pull requests in the editor you already use, many checkouts at once"
  homepage "https://github.com/uhvesta/knowledge-base/tree/main/crates/rb"
  version "0.3.41"
  license "Apache-2.0"

  depends_on "git"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.41/rb-0.3.41-aarch64-apple-darwin.tar.gz"
      sha256 "0d347e171f30e777cf86df3c3344ad876a4fb49568c6220525426ed362310967"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.41/rb-0.3.41-x86_64-apple-darwin.tar.gz"
      sha256 "ea4a91ebfc45df45ee6564ba82368ad55d1136478862334c9eb243f5d385afe1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.41/rb-0.3.41-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7ac761b5314939ed5c31fa7c6f9dfc53e331cb923277f613665bfdf07c1af383"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.41/rb-0.3.41-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b61f4aa76e42047c013c7b29e2579e0a6baea1b201f9be198f50a70eab29e69f"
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
