class Rb < Formula
  desc "Review pull requests in the editor you already use, many checkouts at once"
  homepage "https://github.com/uhvesta/knowledge-base/tree/main/crates/rb"
  version "0.3.17"
  license "Apache-2.0"

  depends_on "git"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.17/rb-0.3.17-aarch64-apple-darwin.tar.gz"
      sha256 "d40d0d5a54641ffcb41766317f6bf979af52240eca39b0dfa5455b28915d29e4"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.17/rb-0.3.17-x86_64-apple-darwin.tar.gz"
      sha256 "7ae2d47f022c5dfb1e67714332fc4701fdfb1077ee79cd3309919e0b2ceb6518"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.17/rb-0.3.17-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d0affff6d58207297306663907e25840ae4537d38a215f8d1f851166ed3f71b2"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.17/rb-0.3.17-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9886b31d945764f5e99d218f4b0290656a99ec0bc440868fd2af3028539cca4c"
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
