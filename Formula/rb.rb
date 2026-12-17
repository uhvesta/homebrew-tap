class Rb < Formula
  desc "Review pull requests in the editor you already use, many checkouts at once"
  homepage "https://github.com/uhvesta/knowledge-base/tree/main/crates/rb"
  version "0.3.16"
  license "Apache-2.0"

  depends_on "git"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.16/rb-0.3.16-aarch64-apple-darwin.tar.gz"
      sha256 "192ebb3d05de3fdfe0e9809663cf528648a824afbf2eaffa2887c2ba95d9b772"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.16/rb-0.3.16-x86_64-apple-darwin.tar.gz"
      sha256 "7a6a1a33ad59ec7ba6c6d7e8f6e97ed7782ae7ee1be2dddf0feabc526bd41984"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.16/rb-0.3.16-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8757ced44db5d2ea1f092282eccb33da749ce2416e1bc8551a1f7b8640588f1a"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.16/rb-0.3.16-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c3467c01e429407cf0530cab216b833816cef96d30e85308301df598d590f9af"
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
