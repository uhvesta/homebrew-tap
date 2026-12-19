class Kb < Formula
  desc "Structured markdown knowledge base with statuses, links, history and a web UI"
  homepage "https://github.com/uhvesta/knowledge-base"
  version "0.3.28"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.28/kb-0.3.28-aarch64-apple-darwin.tar.gz"
      sha256 "1237fe79b5121281af3e08cb1fc0b91c80cfd0cbb67455772c7d885db2e3ea91"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.28/kb-0.3.28-x86_64-apple-darwin.tar.gz"
      sha256 "9404a4e9bbe5b67196343e11b2506cc737631272950d9c1e88ce9bddfb28d756"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.28/kb-0.3.28-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "53db24db12709a2e7b60ccfc46bbbea4289095dbe096d2ae9666f850f5d136aa"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.28/kb-0.3.28-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8a5d8efce215444d9f019b4e00a56933efc2eef70b2d073d4ea2cdf4cbdd07bc"
    end
  end

  def install
    bin.install "kb"
  end

  test do
    assert_match "kb #{version}", shell_output("#{bin}/kb --version")
  end
end
