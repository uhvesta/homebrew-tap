class Kb < Formula
  desc "Structured markdown knowledge base with statuses, links, history and a web UI"
  homepage "https://github.com/uhvesta/knowledge-base"
  version "0.3.57"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.57/kb-0.3.57-aarch64-apple-darwin.tar.gz"
      sha256 "ea3b8f493f7f6c15f1f821e12b7179047e4230c75151e9272fc76290eb526548"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.57/kb-0.3.57-x86_64-apple-darwin.tar.gz"
      sha256 "db68fdcc211481e373c086bd8774eec1114aeea7bab423079540ed767e40e2e9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.57/kb-0.3.57-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "16f38c6efe2696cf8a501e030054008e34a7fab9d0eb5c8eb0f9deb9b4cbc52f"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.57/kb-0.3.57-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "78db7863d9d8e0b372c1c2a84ebebc86a71344f71a0930ca82c760df850fbed1"
    end
  end

  def install
    bin.install "kb"
  end

  test do
    assert_match "kb #{version}", shell_output("#{bin}/kb --version")
  end
end
