class Rb < Formula
  desc "Review pull requests in the editor you already use, many checkouts at once"
  homepage "https://github.com/uhvesta/knowledge-base/tree/main/crates/rb"
  version "0.3.35"
  license "Apache-2.0"

  depends_on "git"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.35/rb-0.3.35-aarch64-apple-darwin.tar.gz"
      sha256 "25456a3f75eeb7c70ebed12c848f4b68939830691add3f3957f83afbaee7d2c5"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.35/rb-0.3.35-x86_64-apple-darwin.tar.gz"
      sha256 "221fb60f09e79f93feb32c998d2044a48018de2b445c234367ff9cc22bf7447b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.35/rb-0.3.35-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d135670450a6721d8d6ef2f45c0a514b06e2e920ea279b92fa66721509ae3399"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.35/rb-0.3.35-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5682865abc2d063b5e01483cedc54b91f51dce4e13060e9c823787bc79650165"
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
