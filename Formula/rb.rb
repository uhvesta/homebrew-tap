class Rb < Formula
  desc "Review pull requests in the editor you already use, many checkouts at once"
  homepage "https://github.com/uhvesta/knowledge-base/tree/main/crates/rb"
  version "0.3.30"
  license "Apache-2.0"

  depends_on "git"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.30/rb-0.3.30-aarch64-apple-darwin.tar.gz"
      sha256 "0fd4b0b4867e9adfb9d0de2b8e84e75368b23a83063400fab177263326b0c521"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.30/rb-0.3.30-x86_64-apple-darwin.tar.gz"
      sha256 "a562bdf7156ce3825e24e1316a39fc11a0abee6a3924d43c2fd8b02de3a8210d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.30/rb-0.3.30-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "062f2ecabb2faff49f60ac4b181327a0450f1affed81f8237ceeb32a7a81819e"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.30/rb-0.3.30-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "28740d1bb8b8b8f690d57bb0628dc5d49e29bd43b1c3a87b0482b42e1c769056"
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
