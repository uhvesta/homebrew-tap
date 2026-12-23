class Rb < Formula
  desc "Review pull requests in the editor you already use, many checkouts at once"
  homepage "https://github.com/uhvesta/knowledge-base/tree/main/crates/rb"
  version "0.3.48"
  license "Apache-2.0"

  depends_on "git"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.48/rb-0.3.48-aarch64-apple-darwin.tar.gz"
      sha256 "75546a14104950ba33bb53ea3219a847a99cf0976ffc336dc5aa25175f6359c0"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.48/rb-0.3.48-x86_64-apple-darwin.tar.gz"
      sha256 "4ef062a2b04a6707f53093fffcdc06a17240426ed962aade857e4d5630a2b025"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.48/rb-0.3.48-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4ac8fb89e5b6e011a106aafd686f86333229d8a1bf89922b60b6299294e5fab7"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.48/rb-0.3.48-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "451e34e7e5a0f0beddae24145ced30ab387f61e43e16bfc9362d33afd9f44311"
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
