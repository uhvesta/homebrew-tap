class Rb < Formula
  desc "Review pull requests in the editor you already use, many checkouts at once"
  homepage "https://github.com/uhvesta/knowledge-base/tree/main/crates/rb"
  version "0.3.27"
  license "Apache-2.0"

  depends_on "git"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.27/rb-0.3.27-aarch64-apple-darwin.tar.gz"
      sha256 "ef6375aa19517bdf81f303a882217370514c8933a826a33dd3d471c28e4a1524"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.27/rb-0.3.27-x86_64-apple-darwin.tar.gz"
      sha256 "3f238cd9b632f361ab9d01a70164a91937ce1dc26e6283526013465aa6d03b42"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.27/rb-0.3.27-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b1cb2746a854c53d951c6b6906957f140b6a0e4221b53711addbd37ea0d1a1db"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.27/rb-0.3.27-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8940af035562e36eb6d19212f5568d89b8a93bceb7dff0593a526d6feb75f753"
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
