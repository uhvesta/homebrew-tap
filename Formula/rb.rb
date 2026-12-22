class Rb < Formula
  desc "Review pull requests in the editor you already use, many checkouts at once"
  homepage "https://github.com/uhvesta/knowledge-base/tree/main/crates/rb"
  version "0.3.33"
  license "Apache-2.0"

  depends_on "git"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.33/rb-0.3.33-aarch64-apple-darwin.tar.gz"
      sha256 "6f329084f71ae93da8b7befd6dec456972cefc56a81de1edde8163e62d794a81"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.33/rb-0.3.33-x86_64-apple-darwin.tar.gz"
      sha256 "cf203303d28f422baedb0af54fe57b9c5ee7739ba50d588c01809490631be765"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.33/rb-0.3.33-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "73f4d76001240b5825c10f37c2ef54a0a6aaed0036cf11d10c52175ce0055899"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.33/rb-0.3.33-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7da5c574840851e230cb071d01537b847faa9f4a2dc876fd12fbae6656bcd04a"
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
