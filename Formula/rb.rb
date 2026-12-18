class Rb < Formula
  desc "Review pull requests in the editor you already use, many checkouts at once"
  homepage "https://github.com/uhvesta/knowledge-base/tree/main/crates/rb"
  version "0.3.26"
  license "Apache-2.0"

  depends_on "git"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.26/rb-0.3.26-aarch64-apple-darwin.tar.gz"
      sha256 "bd24f0f7d777a92b096984cd2b75f2c3025156a0161c034043786f278b25fbcd"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.26/rb-0.3.26-x86_64-apple-darwin.tar.gz"
      sha256 "19a9389ddd09aa7999f843750ee6a09531682b180b29ba9b65f55cf5a69cd21c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.26/rb-0.3.26-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e258c8fa996883edbeba72c8af7b5e33e229561c715e9aa0428c712a328ece19"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.26/rb-0.3.26-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6b6c43acc08ab53fd946d4ccb8e44e2455e290aa567fcc195997f57b2da9f8b2"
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
