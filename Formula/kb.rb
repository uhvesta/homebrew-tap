class Kb < Formula
  desc "Structured markdown knowledge base with statuses, links, history and a web UI"
  homepage "https://github.com/uhvesta/knowledge-base"
  version "0.3.45"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.45/kb-0.3.45-aarch64-apple-darwin.tar.gz"
      sha256 "5ead63bcf5b997c343b80fe1a1f78c286963cd3820c3b39f7ae7693d3aa50b4b"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.45/kb-0.3.45-x86_64-apple-darwin.tar.gz"
      sha256 "8efbe52e51c3f6771022ff068e999ade67b234729c06b27b37ee9ee885ec9753"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.45/kb-0.3.45-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "cf15d48bf7174fc6a41abac6fa2e0fa26a32b1c8be2662c444854ed80649d0d1"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.45/kb-0.3.45-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3bb5710e98152417452901facb54f55da389e553663dd977c1b3c62b96346c24"
    end
  end

  def install
    bin.install "kb"
  end

  test do
    assert_match "kb #{version}", shell_output("#{bin}/kb --version")
  end
end
