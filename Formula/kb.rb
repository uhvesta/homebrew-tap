class Kb < Formula
  desc "Structured markdown knowledge base with statuses, links, history and a web UI"
  homepage "https://github.com/uhvesta/knowledge-base"
  version "0.2.9"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.2.9/kb-0.2.9-aarch64-apple-darwin.tar.gz"
      sha256 "f119cbd051827ee552dcd979f3f60ae31f7efd7877f83ae6005f464080d59552"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.2.9/kb-0.2.9-x86_64-apple-darwin.tar.gz"
      sha256 "81a7dfeb08f8e7866f182925f1f1dba78523695ccb8706bf463af3cfed6fd7eb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.2.9/kb-0.2.9-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "6753349138df2924a7352cc23ebaa06b536219338b47f1338e4f7cee687d9abb"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.2.9/kb-0.2.9-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "14c7110cfde88439c31f0f14096fc6b35f7d0c10d6beffc3accf36f1e2bcfe7b"
    end
  end

  def install
    bin.install "kb"
  end

  test do
    assert_match "kb #{version}", shell_output("#{bin}/kb --version")
  end
end
