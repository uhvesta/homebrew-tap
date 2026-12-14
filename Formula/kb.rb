class Kb < Formula
  desc "Structured markdown knowledge base with statuses, links, history and a web UI"
  homepage "https://github.com/uhvesta/knowledge-base"
  version "0.2.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.2.2/kb-0.2.2-aarch64-apple-darwin.tar.gz"
      sha256 "14dbf078aff3e9fb255f8f1f11883cfcf57e1cc300198ad9590854a1f93deadd"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.2.2/kb-0.2.2-x86_64-apple-darwin.tar.gz"
      sha256 "fbf3c0fc7fc7b7a46c07a1e9ca44519b5551393bc8996c5f38151de00bb925fb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.2.2/kb-0.2.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "64ed16bd5d14b9defd0454b20b8e281b7a805ceb1be47c047b307e727a250da7"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.2.2/kb-0.2.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "20d243605af545ab28f141e6aeb39629c8889fb408aaf86bd187e65a99663ae9"
    end
  end

  def install
    bin.install "kb"
  end

  test do
    assert_match "kb #{version}", shell_output("#{bin}/kb --version")
  end
end
