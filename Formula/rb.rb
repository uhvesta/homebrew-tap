class Rb < Formula
  desc "Review pull requests in the editor you already use, many checkouts at once"
  homepage "https://github.com/uhvesta/knowledge-base/tree/main/crates/rb"
  version "0.3.37"
  license "Apache-2.0"

  depends_on "git"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.37/rb-0.3.37-aarch64-apple-darwin.tar.gz"
      sha256 "3d4d953bfcab6fdb8f18f9bc2a6c2b53af96235a1e969ae049e8bfcfa6e99ed9"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.37/rb-0.3.37-x86_64-apple-darwin.tar.gz"
      sha256 "484147378b2330d23bbc137daa0e00853a01bdb9024314274693f9c3666c1c60"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.37/rb-0.3.37-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e74ec2a3da9d76b6e85e46963e73fee9ec001d02effe6a704563489ed6b0b25d"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.37/rb-0.3.37-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f1db4269ee0171c6731b0830f22fd9a707c6c45846521c4a757f2f33875bc84e"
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
