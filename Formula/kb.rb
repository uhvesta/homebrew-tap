class Kb < Formula
  desc "Structured markdown knowledge base with statuses, links, history and a web UI"
  homepage "https://github.com/uhvesta/knowledge-base"
  version "0.3.34"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.34/kb-0.3.34-aarch64-apple-darwin.tar.gz"
      sha256 "cd2a6df795dea400c150ed09195d9a6e292307c5341c010c9f5354b7c2444b7a"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.34/kb-0.3.34-x86_64-apple-darwin.tar.gz"
      sha256 "61267587718207c72a714e14781bce08e8ac95c2774aa86bf8436611bcb6b116"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.34/kb-0.3.34-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "be37f7be6daecdd64c73acbae8b7e08f85624ca636d42bfa1380beb9ced0202d"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.34/kb-0.3.34-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ada12626663bd505de8c0c9b5e9aa55c122fb5b3e92fe34d250b10d8b8b699f9"
    end
  end

  def install
    bin.install "kb"
  end

  test do
    assert_match "kb #{version}", shell_output("#{bin}/kb --version")
  end
end
