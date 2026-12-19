class Rb < Formula
  desc "Review pull requests in the editor you already use, many checkouts at once"
  homepage "https://github.com/uhvesta/knowledge-base/tree/main/crates/rb"
  version "0.3.28"
  license "Apache-2.0"

  depends_on "git"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.28/rb-0.3.28-aarch64-apple-darwin.tar.gz"
      sha256 "0ddb3a0109d536508a10c562cdae4599cf256aae1a505bfc5b7ccb02d6ab41f3"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.28/rb-0.3.28-x86_64-apple-darwin.tar.gz"
      sha256 "f7810cec08272238a4ab619bd68e90507ad370939ece57453c21f545489d3989"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.28/rb-0.3.28-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8c6ab67846f56979a6de0e10f5671aa8a98577feb80d2aba17d9df0bd477ae21"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.28/rb-0.3.28-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8524f7cab1d25645a181897c0fa670acc6281e0c7b07a883ee0b3c5b48d96809"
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
