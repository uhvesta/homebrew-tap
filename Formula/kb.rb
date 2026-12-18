class Kb < Formula
  desc "Structured markdown knowledge base with statuses, links, history and a web UI"
  homepage "https://github.com/uhvesta/knowledge-base"
  version "0.3.24"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.24/kb-0.3.24-aarch64-apple-darwin.tar.gz"
      sha256 "19ef958d9e33e05b66fa2755a27c2ca5a31e4b6c1d3a40a1f0222bbd0d007f9e"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.24/kb-0.3.24-x86_64-apple-darwin.tar.gz"
      sha256 "ccfa46aca7da291ddc6505021df0792d1c60c53b3e21c1800111f6a2cc0f1e60"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.24/kb-0.3.24-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "6d092c62949e0826c73f10a797c8d2799ce8c7c65ceeed1b3f61cee25cc64552"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.24/kb-0.3.24-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b7daccdf0d48c94b7b3c6c8a891fd901b1f394f111750d18c7f61f61aa7d8f2e"
    end
  end

  def install
    bin.install "kb"
  end

  test do
    assert_match "kb #{version}", shell_output("#{bin}/kb --version")
  end
end
