class Rb < Formula
  desc "Review pull requests in the editor you already use, many checkouts at once"
  homepage "https://github.com/uhvesta/knowledge-base/tree/main/crates/rb"
  version "0.3.10"
  license "Apache-2.0"

  depends_on "git"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.10/rb-0.3.10-aarch64-apple-darwin.tar.gz"
      sha256 "aaad738d5a3f49df14789055118af61aab7ed11a5d302b420b943722be959d2e"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.10/rb-0.3.10-x86_64-apple-darwin.tar.gz"
      sha256 "c325742d073562b124da13e9027f8f7fa50eb412a09a4abbb0f26d904f2280da"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.10/rb-0.3.10-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "46640ddb79e1fa1179efe26190b6ac66fd910ba3b714cab0b64360e709e42755"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.10/rb-0.3.10-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8bec98184c4bd2893bc442dce9c0ce4d531d5036e99f213d907605b2daa9c0c7"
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
