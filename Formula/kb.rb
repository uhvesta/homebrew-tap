class Kb < Formula
  desc "Structured markdown knowledge base with statuses, links, history and a web UI"
  homepage "https://github.com/uhvesta/knowledge-base"
  version "0.3.6"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.6/kb-0.3.6-aarch64-apple-darwin.tar.gz"
      sha256 "34192c0d4b2fd939301d5224a62226b68955e9d509ae441d0f473a62410fa1cb"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.6/kb-0.3.6-x86_64-apple-darwin.tar.gz"
      sha256 "dbb82b7acc3e2202b55de39dc3709c83b522021f6510f41303c8858fd8a9bb2f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.6/kb-0.3.6-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "46e043d40066dcc5709c2dfe3df9d81df3fa3e70c4ec0937f0c6da537bfc7d3a"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.6/kb-0.3.6-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "543706af048a675a88a40ec5cd7f26072b50fa10ec02d31e0bd344b2c099d022"
    end
  end

  def install
    bin.install "kb"
  end

  test do
    assert_match "kb #{version}", shell_output("#{bin}/kb --version")
  end
end
