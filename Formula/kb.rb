class Kb < Formula
  desc "Structured markdown knowledge base with statuses, links, history and a web UI"
  homepage "https://github.com/uhvesta/knowledge-base"
  version "0.3.20"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.20/kb-0.3.20-aarch64-apple-darwin.tar.gz"
      sha256 "1b29f82ff8863306562c383e075ffc3b1e96329a9ee56debbe2b9599e1a29c94"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.20/kb-0.3.20-x86_64-apple-darwin.tar.gz"
      sha256 "a4f9bbaa88574c3036543a468fd9b59a1f4db10b0d66cb7e04234912f7b2322f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.20/kb-0.3.20-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "6cc77f53c8addf1d6e021e098c3efe2558b602a6fad90f013d5e6f8e3dc9753b"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.20/kb-0.3.20-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "de4e8728de755103544b613857d63879496de42666fc791d82b4e5772288f9d1"
    end
  end

  def install
    bin.install "kb"
  end

  test do
    assert_match "kb #{version}", shell_output("#{bin}/kb --version")
  end
end
