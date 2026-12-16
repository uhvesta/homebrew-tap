class Rb < Formula
  desc "Review pull requests in the editor you already use, many checkouts at once"
  homepage "https://github.com/uhvesta/knowledge-base/tree/main/crates/rb"
  version "0.3.7"
  license "Apache-2.0"

  depends_on "git"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.7/rb-0.3.7-aarch64-apple-darwin.tar.gz"
      sha256 "6d9613670a59a9ec96f2e2a4b8fece9e6986a8c7ccb49edb92ca769ad6995224"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.7/rb-0.3.7-x86_64-apple-darwin.tar.gz"
      sha256 "d8f1b2d40de3b284ebab72d27499dcee8b832740c467b9d0cee3b0d9d0e048c7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.7/rb-0.3.7-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "04ecbade77fd76c6eb27342e564da98181e4b9ba6b4878d1495fb2694bf57143"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.7/rb-0.3.7-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "aed8c114561b2aea0d4b13f8d5c5654da80a93835c72c3cf02956244cce5f981"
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
