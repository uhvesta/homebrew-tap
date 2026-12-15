class Kb < Formula
  desc "Structured markdown knowledge base with statuses, links, history and a web UI"
  homepage "https://github.com/uhvesta/knowledge-base"
  version "0.3.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.0/kb-0.3.0-aarch64-apple-darwin.tar.gz"
      sha256 "c5d2205233675acea9a70d3e014735e4ce69ae01b8101ff7da153a9bae375a67"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.0/kb-0.3.0-x86_64-apple-darwin.tar.gz"
      sha256 "3c7128448f9263baa4d2024a88300d218d498ec3cd0ef6526f0e1a45ee236f86"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.0/kb-0.3.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "fc820577c1b9e472145ffcbefffafaae0031abe5047468e174cb520037e5ea77"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.0/kb-0.3.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d283c667e5d4ccc100a1f54987c6b96a99f77d6d4df9200679d6f21416f8531f"
    end
  end

  def install
    bin.install "kb"
  end

  test do
    assert_match "kb #{version}", shell_output("#{bin}/kb --version")
  end
end
