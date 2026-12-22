class Rb < Formula
  desc "Review pull requests in the editor you already use, many checkouts at once"
  homepage "https://github.com/uhvesta/knowledge-base/tree/main/crates/rb"
  version "0.3.31"
  license "Apache-2.0"

  depends_on "git"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.31/rb-0.3.31-aarch64-apple-darwin.tar.gz"
      sha256 "4a6743b6043c93205da067b6a840ff58f67633018fd4349f7c6699145633824e"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.31/rb-0.3.31-x86_64-apple-darwin.tar.gz"
      sha256 "cfad3d03b0efcaaf8162e4df83caea3d19f032e9c349a5fe81af42a66bc1b758"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.31/rb-0.3.31-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "bbabef9022ebe01f3399f8646b0fa4030a934b166122c2865f3b9ad23527b3cd"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.31/rb-0.3.31-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3422ab4f0a37e1f8250a95667f3c8fba36316cba0690eb74307f16b03d71ed1d"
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
