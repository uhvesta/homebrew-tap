class Rb < Formula
  desc "Review pull requests in the editor you already use, many checkouts at once"
  homepage "https://github.com/uhvesta/knowledge-base/tree/main/crates/rb"
  version "0.3.14"
  license "Apache-2.0"

  depends_on "git"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.14/rb-0.3.14-aarch64-apple-darwin.tar.gz"
      sha256 "45ace8a19c30c38aabbc0fb9a0a9a050857554aea18c3d957438f4594571d3b3"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.14/rb-0.3.14-x86_64-apple-darwin.tar.gz"
      sha256 "bf4d9b91102c691830302056b78cc9be314476a66740f3af964ef4080b9085ac"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.14/rb-0.3.14-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "fa055955928ca4dbcaeb2defcc5426fe571fffa648a85a1fa3c5e8531db7715d"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.14/rb-0.3.14-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4ac8ac2c07efd1a7cc64f11dcef4f4c52a0528d85259f54ecd7f93d11260b7e8"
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
