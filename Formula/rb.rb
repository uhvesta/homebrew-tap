class Rb < Formula
  desc "Review pull requests in the editor you already use, many checkouts at once"
  homepage "https://github.com/uhvesta/knowledge-base/tree/main/crates/rb"
  version "0.3.39"
  license "Apache-2.0"

  depends_on "git"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.39/rb-0.3.39-aarch64-apple-darwin.tar.gz"
      sha256 "3337e061a17d052741e5617056041eef53d8869e52a7ca0a7bd5ca4467ead52f"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.39/rb-0.3.39-x86_64-apple-darwin.tar.gz"
      sha256 "f981d8d3e25e9cdb69ee1808f90f0b4eaaf4c04fbdb939004c93498586fd1019"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.39/rb-0.3.39-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "2c9b2fc387ad5d79d609412c0b7aa1d4e7bf80917c7e654241a6e3e15b1a5c60"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.39/rb-0.3.39-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "046a1fe888dbf3892b38c212159bc9ff06b183d9fae0e0ad73e9f460da59a1e7"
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
