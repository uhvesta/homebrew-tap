class Rb < Formula
  desc "Review pull requests in the editor you already use, many checkouts at once"
  homepage "https://github.com/uhvesta/knowledge-base/tree/main/crates/rb"
  version "0.3.23"
  license "Apache-2.0"

  depends_on "git"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.23/rb-0.3.23-aarch64-apple-darwin.tar.gz"
      sha256 "a9e82c9208946f541e6153803e0ccb388452f254f0308b673bb5aaf3e4f8af86"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.23/rb-0.3.23-x86_64-apple-darwin.tar.gz"
      sha256 "208ab7a5c01978f30795f90e3bbc83d6696b0da81973414cbad50f95ac701d62"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.23/rb-0.3.23-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f6fb17a89221c504824ef1ed604c3a6840e94a5e99028deffa1a0bb80cba0ac3"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.23/rb-0.3.23-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c1449082812ea7e76a3c62c046c2ebbd86526b2954f0c0565f0ed06402059621"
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
