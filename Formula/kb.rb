class Kb < Formula
  desc "Structured markdown knowledge base with statuses, links, history and a web UI"
  homepage "https://github.com/uhvesta/knowledge-base"
  version "0.3.31"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.31/kb-0.3.31-aarch64-apple-darwin.tar.gz"
      sha256 "5ea9d00cdde6f74e1e31fc0060767460623a98b0f285cfabe28b6d70dfbc14cb"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.31/kb-0.3.31-x86_64-apple-darwin.tar.gz"
      sha256 "14ad3209a449215b48a3af476330eec246cd0483902a5b1f5a3deb3fd88bfb93"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.31/kb-0.3.31-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4d8d2e0102c16b5d8f383554bc4b16cc2a109d4da67e8c6be53f1f17eaf9ad36"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.31/kb-0.3.31-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "99cbbfa63374deaf3a0b76a72517160a2b4f1ff40ab22dcbfa14986aac160f97"
    end
  end

  def install
    bin.install "kb"
  end

  test do
    assert_match "kb #{version}", shell_output("#{bin}/kb --version")
  end
end
