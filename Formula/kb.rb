class Kb < Formula
  desc "Structured markdown knowledge base with statuses, links, history and a web UI"
  homepage "https://github.com/uhvesta/knowledge-base"
  version "0.3.16"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.16/kb-0.3.16-aarch64-apple-darwin.tar.gz"
      sha256 "8fcd10b42529e8978c3705d6eca3f07d290498246697496940c00c88d269df56"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.16/kb-0.3.16-x86_64-apple-darwin.tar.gz"
      sha256 "484f36861489c6fc985055d33632de58fee1f4151ccecb75fcb3a0134aaed40d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.16/kb-0.3.16-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "91a70c7e981933f315a4b5a71c03ebf7db13f6e9467bf1e0201d7133278d1c7d"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.16/kb-0.3.16-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3ac4bdf4f219a8b1ae10c7de163ba6834e5653ce2ee63a0755621683becea41d"
    end
  end

  def install
    bin.install "kb"
  end

  test do
    assert_match "kb #{version}", shell_output("#{bin}/kb --version")
  end
end
