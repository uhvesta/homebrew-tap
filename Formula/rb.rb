class Rb < Formula
  desc "Review pull requests in the editor you already use, many checkouts at once"
  homepage "https://github.com/uhvesta/knowledge-base/tree/main/crates/rb"
  version "0.3.5"
  license "Apache-2.0"

  depends_on "git"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.5/rb-0.3.5-aarch64-apple-darwin.tar.gz"
      sha256 "d104f28724d6aae70743bd2f78520aa6c2ee99928e45d27ed1d727fff9a19fb9"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.5/rb-0.3.5-x86_64-apple-darwin.tar.gz"
      sha256 "efda7d23077d2da1f4064ead76d2519682fed6bd802f226e51a78c383fd64405"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.5/rb-0.3.5-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "224e8f97c8b5bf080ddef0fd3852cb8185401debbd4cbe2e3aacc653cfc06780"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.5/rb-0.3.5-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0371ffd788710308a8371f5c8388c802e08945b63b57c6e855d9d5576a44688b"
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
