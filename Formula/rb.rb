class Rb < Formula
  desc "Review pull requests in the editor you already use, many checkouts at once"
  homepage "https://github.com/uhvesta/knowledge-base/tree/main/crates/rb"
  version "0.3.11"
  license "Apache-2.0"

  depends_on "git"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.11/rb-0.3.11-aarch64-apple-darwin.tar.gz"
      sha256 "3a1ad5c59e8a8d22b53379dd75af1f587ef05e8c1014a1612c86cc6141b97649"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.11/rb-0.3.11-x86_64-apple-darwin.tar.gz"
      sha256 "7637b3fc8ab3dd3be532c9e8ea1db7ec963514ac4ced0b7b486ff1c9a33d99d2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.11/rb-0.3.11-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b2e9c955b7158a9e12bc9278834dc51af073013d619c7e34f6dfdd572ac00f78"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.11/rb-0.3.11-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "31005377b3af010e3db7a68294c6c01c72d87fe1ff75959c170d6ab3a181b2ba"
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
