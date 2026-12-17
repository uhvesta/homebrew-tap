class Rb < Formula
  desc "Review pull requests in the editor you already use, many checkouts at once"
  homepage "https://github.com/uhvesta/knowledge-base/tree/main/crates/rb"
  version "0.3.12"
  license "Apache-2.0"

  depends_on "git"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.12/rb-0.3.12-aarch64-apple-darwin.tar.gz"
      sha256 "426834ca63f1840a43849b697463f383a00a337587b7d57e619355f635f6af16"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.12/rb-0.3.12-x86_64-apple-darwin.tar.gz"
      sha256 "c146d8727817953c585365aec8449110ed8308ae6e3bddd37162a2eb87454330"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.12/rb-0.3.12-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "bcf99e08f509560f167f53ee6ac602676f5f58e7e644902850dae15d3b6e625f"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.12/rb-0.3.12-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "63a17723ad7894b4168a513cbc434565ca48cc2a698b6c6c81ba4e9ad64d97e1"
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
