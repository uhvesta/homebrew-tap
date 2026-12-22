class Rb < Formula
  desc "Review pull requests in the editor you already use, many checkouts at once"
  homepage "https://github.com/uhvesta/knowledge-base/tree/main/crates/rb"
  version "0.3.34"
  license "Apache-2.0"

  depends_on "git"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.34/rb-0.3.34-aarch64-apple-darwin.tar.gz"
      sha256 "db35d98f9e44890edd78ba747205ba9f00458dc50b4c1d82f2b531259bab7c85"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.34/rb-0.3.34-x86_64-apple-darwin.tar.gz"
      sha256 "eacd0c7a949bc322fb02f58c8eba511432338789baf0a275c246454d82f84cbb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.34/rb-0.3.34-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "26f2a5121ace2d93306d0c0b5a87a65de7c94fa5c1db8e38a098210a6e2daf76"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.34/rb-0.3.34-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "31d5048d45de716f1f877e2cdc1c91a4e24962dc434296f94a81fe852a4d593f"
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
