class Rb < Formula
  desc "Review pull requests in the editor you already use, many checkouts at once"
  homepage "https://github.com/uhvesta/knowledge-base/tree/main/crates/rb"
  version "0.3.47"
  license "Apache-2.0"

  depends_on "git"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.47/rb-0.3.47-aarch64-apple-darwin.tar.gz"
      sha256 "18147c2393f76b9389a52ff320e9a8c09bf66de16dcf223e8555abc48cd69427"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.47/rb-0.3.47-x86_64-apple-darwin.tar.gz"
      sha256 "c215940d4282289d8b231f2f5fb6e1d506f9978e895f0c8e821c738667c7b838"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.47/rb-0.3.47-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5c1ea8237ca03b834c5d89ae04053ae2499859ee116fc6f3a623c8cf7eacfeac"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.47/rb-0.3.47-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2d2c83f41db2f1e4ba5f776f14978963b60154dfab62e812f07c9c9b33b6801e"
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
