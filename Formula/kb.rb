class Kb < Formula
  desc "Structured markdown knowledge base with statuses, links, history and a web UI"
  homepage "https://github.com/uhvesta/knowledge-base"
  version "0.2.8"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.2.8/kb-0.2.8-aarch64-apple-darwin.tar.gz"
      sha256 "73d1a32e93b3c8e6c786424650c0bdfe7a7da39739b809c00218e897b4c5aa2f"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.2.8/kb-0.2.8-x86_64-apple-darwin.tar.gz"
      sha256 "b8d37e32aba6715431840f538b3b7e5dd8db3e04e5709e0de9bb2b5ecab56fa9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.2.8/kb-0.2.8-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5919e1f7d829c73547659b1bfea88e73b86c0cf8eb07a864a42ec62359029950"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.2.8/kb-0.2.8-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3d84d48002bd53052298d9131d5c78830fe4096cfe77e86ed53cc219ae6ee446"
    end
  end

  def install
    bin.install "kb"
  end

  test do
    assert_match "kb #{version}", shell_output("#{bin}/kb --version")
  end
end
