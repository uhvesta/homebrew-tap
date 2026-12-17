class Rb < Formula
  desc "Review pull requests in the editor you already use, many checkouts at once"
  homepage "https://github.com/uhvesta/knowledge-base/tree/main/crates/rb"
  version "0.3.9"
  license "Apache-2.0"

  depends_on "git"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.9/rb-0.3.9-aarch64-apple-darwin.tar.gz"
      sha256 "666f33e01dcbc6934e21fedb5e62199303d03b2de03b1e52db141f7fcb546c28"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.9/rb-0.3.9-x86_64-apple-darwin.tar.gz"
      sha256 "05b8d53d93c9b7ecc6526799c5d6fbaa1366f6a17717b9452917819ca1a34b78"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.9/rb-0.3.9-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f377c079aa7357ca3cae3d9e21264ea7f58ada8aa900b0356b3ba272cb9f40a0"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.9/rb-0.3.9-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "fee5f27333c9bcf8237f7598a46c2bfb409c9ffc01df4898f24402c52ea1d58d"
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
