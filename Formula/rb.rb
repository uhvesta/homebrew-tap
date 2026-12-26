class Rb < Formula
  desc "Review pull requests in the editor you already use, many checkouts at once"
  homepage "https://github.com/uhvesta/knowledge-base/tree/main/crates/rb"
  version "0.3.57"
  license "Apache-2.0"

  depends_on "git"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.57/rb-0.3.57-aarch64-apple-darwin.tar.gz"
      sha256 "c5c3a7807b73d26751916bd6fcfc4ba130d65e5e718adfdae85529c3eb077cdf"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.57/rb-0.3.57-x86_64-apple-darwin.tar.gz"
      sha256 "f9297d58dac575934f8872c0a2b659e09d7b7bc4532ab0821c21ad64651cd9b9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.57/rb-0.3.57-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "384c075f73e631daae6b7ba4ecf51c32e2cba88d627f676e498b841aebe873a0"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.57/rb-0.3.57-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7ea7b630114e8d704b9a50d3429cfe7a9b9642f919d830b1a0defceb3c51b260"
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
