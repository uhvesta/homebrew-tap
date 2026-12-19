class Kb < Formula
  desc "Structured markdown knowledge base with statuses, links, history and a web UI"
  homepage "https://github.com/uhvesta/knowledge-base"
  version "0.3.29"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.29/kb-0.3.29-aarch64-apple-darwin.tar.gz"
      sha256 "cc0c569e8b8d554d6a6d8f69485a257c6c5edbec780b34e8a1b2dc5d94e4fbea"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.29/kb-0.3.29-x86_64-apple-darwin.tar.gz"
      sha256 "2a83e4cbef9e5fb0576907cf3eda5c1c5e1bb21d9033414ab8ea57e9050ba02a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.29/kb-0.3.29-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5d16809bc5ae65b6d4b61981bc42039d166a4f11aab1242e4aaf71f54c281e0e"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.29/kb-0.3.29-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "68d75f3774496dcea3d9c99cb83895fdbd4a8e11cfcf373d927d8a571ee568c7"
    end
  end

  def install
    bin.install "kb"
  end

  test do
    assert_match "kb #{version}", shell_output("#{bin}/kb --version")
  end
end
