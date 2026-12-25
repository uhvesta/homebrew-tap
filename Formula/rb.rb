class Rb < Formula
  desc "Review pull requests in the editor you already use, many checkouts at once"
  homepage "https://github.com/uhvesta/knowledge-base/tree/main/crates/rb"
  version "0.3.52"
  license "Apache-2.0"

  depends_on "git"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.52/rb-0.3.52-aarch64-apple-darwin.tar.gz"
      sha256 "3f925f9a30037777de93db55ef8da7476323e20864c1ce844a6218a3009968ad"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.52/rb-0.3.52-x86_64-apple-darwin.tar.gz"
      sha256 "4ea13d7e21bcbc21be3202b739a18a8c84bd3816f02bf12cbda70cecd2f1fd9f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.52/rb-0.3.52-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "311b797d67f83884f5066c9894e7693d1dc998a6f028f08b3b8dfbb42c4975ad"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.52/rb-0.3.52-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ac613710e39f65e29f6aad51692f1503b71775643c631e616e02130483c3215b"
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
