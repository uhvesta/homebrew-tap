class Rb < Formula
  desc "Review pull requests in the editor you already use, many checkouts at once"
  homepage "https://github.com/uhvesta/knowledge-base/tree/main/crates/rb"
  version "0.3.29"
  license "Apache-2.0"

  depends_on "git"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.29/rb-0.3.29-aarch64-apple-darwin.tar.gz"
      sha256 "a79dfc75fe8f69bac2292f29b5074283c03cfb05391d068814518ebb205e8ad9"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.29/rb-0.3.29-x86_64-apple-darwin.tar.gz"
      sha256 "32c93d375e9626879b482ebebc93722ef9aace021eac28cfc9103b45a5ce5b4d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.29/rb-0.3.29-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ca92257c04e30217485d7842ae1d0c8fba5ec44a49b8bc0ead7e9e5258db74b9"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.29/rb-0.3.29-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ea91de33148dc2ac32ae03b003ba41d91733ee296477a5c50c10b2c216bedc0e"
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
