class Rb < Formula
  desc "Review pull requests in the editor you already use, many checkouts at once"
  homepage "https://github.com/uhvesta/knowledge-base/tree/main/crates/rb"
  version "0.3.24"
  license "Apache-2.0"

  depends_on "git"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.24/rb-0.3.24-aarch64-apple-darwin.tar.gz"
      sha256 "b23bd2547e691b1a6674c9839ec64e6e2fc0aa5a610c09129274b3b6766d467d"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.24/rb-0.3.24-x86_64-apple-darwin.tar.gz"
      sha256 "c565a6c5e3e352a45af5ef7aa7f232ef63e94960f7b635fe77a0324810cdc458"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.24/rb-0.3.24-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0ba7d163608a54c3dd141c7019656e2406157d90e291d4e449ce68305cb9daf4"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.24/rb-0.3.24-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0e7db91865b4b9cdb53940e34adf1523a9a9b0c7d4192b3ba3e3f2ea1cd82722"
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
