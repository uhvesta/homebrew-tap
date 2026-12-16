class Kb < Formula
  desc "Structured markdown knowledge base with statuses, links, history and a web UI"
  homepage "https://github.com/uhvesta/knowledge-base"
  version "0.3.7"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.7/kb-0.3.7-aarch64-apple-darwin.tar.gz"
      sha256 "8babbbb63935622dc1caaa7e217965dea4c3cfcdd0ab217b4c4eac5449740b40"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.7/kb-0.3.7-x86_64-apple-darwin.tar.gz"
      sha256 "e30aa0bb6a5a6bcc3e8dd575a3e90c006ddd8c7fad10d0892f15e90e99e7ceda"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.7/kb-0.3.7-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0da6f9edbd6fc0f57f5348e0cec6f2200120e2794c8a0eaa49104087624a06e9"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.7/kb-0.3.7-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6e991c9d750e1c9494c1bccb8549a1714f72622e077242679305e730f8303981"
    end
  end

  def install
    bin.install "kb"
  end

  test do
    assert_match "kb #{version}", shell_output("#{bin}/kb --version")
  end
end
