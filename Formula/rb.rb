class Rb < Formula
  desc "Review pull requests in the editor you already use, many checkouts at once"
  homepage "https://github.com/uhvesta/knowledge-base/tree/main/crates/rb"
  version "0.3.6"
  license "Apache-2.0"

  depends_on "git"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.6/rb-0.3.6-aarch64-apple-darwin.tar.gz"
      sha256 "2cc3e0d15aac2db6c73ff1917962bdfea76170c21da06d680e8cd6472c2273f5"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.6/rb-0.3.6-x86_64-apple-darwin.tar.gz"
      sha256 "2184a5a77d3fefdd078728ec7da0bd9fb1e7f78eefe7f4397d66af75159c791a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.6/rb-0.3.6-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e933cac04b37642bea9fec8dbf111fff9002520023ed9ec0757621ed8fcf8baf"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.6/rb-0.3.6-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5eb2d80cf572a3dd421743fd0a5b838fdfa9f653aec064e8192c58bb4574ee77"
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
