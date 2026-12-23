class Rb < Formula
  desc "Review pull requests in the editor you already use, many checkouts at once"
  homepage "https://github.com/uhvesta/knowledge-base/tree/main/crates/rb"
  version "0.3.50"
  license "Apache-2.0"

  depends_on "git"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.50/rb-0.3.50-aarch64-apple-darwin.tar.gz"
      sha256 "b71cf8ca643b81dec6542f4159905c60a8a494573b1c4d935e662776113de94b"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.50/rb-0.3.50-x86_64-apple-darwin.tar.gz"
      sha256 "16c07332f9f3627caffe7de56351438bb91304d95bd664271f7c4a9649de5b58"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.50/rb-0.3.50-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "cc7e115906cd10526cd6336cb395f550062bd4868fe159744197065c1c6c8ab1"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.50/rb-0.3.50-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3e94c7c0eb3260474e67f8f04cad8c6ab00ab26b6774228dd849b092519b2f36"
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
