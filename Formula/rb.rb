class Rb < Formula
  desc "Review pull requests in the editor you already use, many checkouts at once"
  homepage "https://github.com/uhvesta/knowledge-base/tree/main/crates/rb"
  version "0.3.40"
  license "Apache-2.0"

  depends_on "git"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.40/rb-0.3.40-aarch64-apple-darwin.tar.gz"
      sha256 "e4bb80b5e62261ae959f7afd1377ffa7295866dd156b19484bbcd01ff3f39739"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.40/rb-0.3.40-x86_64-apple-darwin.tar.gz"
      sha256 "60a679e2e826f0e71cd5f7cbb18455553846e3e3691a67c132df50c3f67f100f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.40/rb-0.3.40-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5c61518560c2a9710fdd13bc1d15a18506539e121e792cdcba686d2a17547950"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.40/rb-0.3.40-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4a139cff38c95cc93e15e6b0c0c6a2195f9cc2c950c19660b3e95f656582a671"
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
