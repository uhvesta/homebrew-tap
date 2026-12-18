class Rb < Formula
  desc "Review pull requests in the editor you already use, many checkouts at once"
  homepage "https://github.com/uhvesta/knowledge-base/tree/main/crates/rb"
  version "0.3.20"
  license "Apache-2.0"

  depends_on "git"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.20/rb-0.3.20-aarch64-apple-darwin.tar.gz"
      sha256 "8e12f925a7c29b46ebdddb8da5095c644fbd29c4e7d6df0ee7a11453e687ad47"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.20/rb-0.3.20-x86_64-apple-darwin.tar.gz"
      sha256 "2db140827c965dc727c7196eb266da0b395feeb23760cad992f808af78b5fea6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.20/rb-0.3.20-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8971cd67e627b973643f34cbe4707f0b75cee1bbc32058261dbb2fd3232f6f90"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.20/rb-0.3.20-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "934a75dfedb9fbadbab51b66310973a5c745fb45214a1f709e8a9cc1f11eb8fa"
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
