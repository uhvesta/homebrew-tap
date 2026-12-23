class Kb < Formula
  desc "Structured markdown knowledge base with statuses, links, history and a web UI"
  homepage "https://github.com/uhvesta/knowledge-base"
  version "0.3.41"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.41/kb-0.3.41-aarch64-apple-darwin.tar.gz"
      sha256 "05dc75215d3698ae157c68f4a7b8050ea42f4c6583b99bfc639fc47d3b1f8a32"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.41/kb-0.3.41-x86_64-apple-darwin.tar.gz"
      sha256 "2d85b812f05877bb951d81fe9fec50e5c73ba6d12fd07d8cdc0c8eb747d49171"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.41/kb-0.3.41-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "593c9023408e3ade215b8909f56661f95681fdede063a00db68218e6643a6aaf"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.41/kb-0.3.41-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5457a988537332346d362ca12d6e2311dce8f2ff6c02b22ddae1562dac076d6e"
    end
  end

  def install
    bin.install "kb"
  end

  test do
    assert_match "kb #{version}", shell_output("#{bin}/kb --version")
  end
end
