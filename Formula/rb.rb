class Rb < Formula
  desc "Review pull requests in the editor you already use, many checkouts at once"
  homepage "https://github.com/uhvesta/knowledge-base/tree/main/crates/rb"
  version "0.3.45"
  license "Apache-2.0"

  depends_on "git"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.45/rb-0.3.45-aarch64-apple-darwin.tar.gz"
      sha256 "b8cdd07066ad3e59e1e5eb5e7add33fb7d6174640010c0b815140f99e4f7c415"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.45/rb-0.3.45-x86_64-apple-darwin.tar.gz"
      sha256 "6b28a92ff179e775dca5d779761616178163e925dc2e8a15da4b68663cb2ba7b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.45/rb-0.3.45-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d36d7b3ce52a3919b305e8742886fb7d38070ead55270ad3f4163d540971efdb"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.45/rb-0.3.45-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "990a07de5911d625de83bc896cb3d2073d53835a6f398068e7b8bb7bc45b60a3"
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
