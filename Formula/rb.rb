class Rb < Formula
  desc "Review pull requests in the editor you already use, many checkouts at once"
  homepage "https://github.com/uhvesta/knowledge-base/tree/main/crates/rb"
  version "0.3.18"
  license "Apache-2.0"

  depends_on "git"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.18/rb-0.3.18-aarch64-apple-darwin.tar.gz"
      sha256 "6baa3c9af399258ac2655baa799a5e49a43f092849f07cd1a6947abc33474d47"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.18/rb-0.3.18-x86_64-apple-darwin.tar.gz"
      sha256 "5510daaa0aa00b822dbd4977c92bfd38be68da5e36a2ad0389da06b14dd9469b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.18/rb-0.3.18-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "97e893be66bb703609ec75726e1ed6360bb9a65b06472cb6a0de7f147f627c6a"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.18/rb-0.3.18-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "62b52b6bb104a400742b63ba364e0e9b97fbfc0a9361f5dd36cb159f824b2a02"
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
