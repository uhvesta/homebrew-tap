class Rb < Formula
  desc "Review pull requests in the editor you already use, many checkouts at once"
  homepage "https://github.com/uhvesta/knowledge-base/tree/main/crates/rb"
  version "0.3.54"
  license "Apache-2.0"

  depends_on "git"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.54/rb-0.3.54-aarch64-apple-darwin.tar.gz"
      sha256 "62e5275e65a14743897193b46876a7968f6596b9089e04a4ec49750243dd4fd3"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.54/rb-0.3.54-x86_64-apple-darwin.tar.gz"
      sha256 "b24686d70d7ce06178f44ab07c56b18668017e4dde4be0df2d3822414943335d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.54/rb-0.3.54-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b6ccbf3613697dbe48daad2e78ce44e885b87f6b109942535e4dc1dd909d27cf"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.54/rb-0.3.54-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c83b11e1c466094bd99207db0c3728db268ee39428068958829d1a1e674b962e"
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
