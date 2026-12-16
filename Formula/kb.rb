class Kb < Formula
  desc "Structured markdown knowledge base with statuses, links, history and a web UI"
  homepage "https://github.com/uhvesta/knowledge-base"
  version "0.3.8"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.8/kb-0.3.8-aarch64-apple-darwin.tar.gz"
      sha256 "fcadd9101fbf048682c2ac4a31ead9e68bb4906b96ad394ba0cf68eb3752d355"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.8/kb-0.3.8-x86_64-apple-darwin.tar.gz"
      sha256 "7faabdb82f2833f01427e112f9f3fa03f926d3dee4b6fc46d5a5c8552d925de7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.8/kb-0.3.8-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ff4e7eaf971e278e7987adaada80296fe7c47fdaa3fcd5bab71944d5883c6eaa"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.8/kb-0.3.8-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "61cac340b63b058b6dd131257b58a6a892afc01a968b4d9cf1802a70a5e9fe31"
    end
  end

  def install
    bin.install "kb"
  end

  test do
    assert_match "kb #{version}", shell_output("#{bin}/kb --version")
  end
end
