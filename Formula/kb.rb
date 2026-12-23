class Kb < Formula
  desc "Structured markdown knowledge base with statuses, links, history and a web UI"
  homepage "https://github.com/uhvesta/knowledge-base"
  version "0.3.44"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.44/kb-0.3.44-aarch64-apple-darwin.tar.gz"
      sha256 "8188f57b0e30afacdd46d03569f1a3111b08a80e08291c920e6160ebbcc7c184"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.44/kb-0.3.44-x86_64-apple-darwin.tar.gz"
      sha256 "836a2a554b2167544c6ae225477773af20a1bf6fb3b242d01abfb40f5d28c0f4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.44/kb-0.3.44-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "1b7344f87d3af016e572c8beb8e4d7569ae46af111e399869705eb3b9dcf8a02"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.44/kb-0.3.44-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8bfa6847a80b2fbaa45b7f0084f64b0c0852c32c78c88d0261ffe0408a85f344"
    end
  end

  def install
    bin.install "kb"
  end

  test do
    assert_match "kb #{version}", shell_output("#{bin}/kb --version")
  end
end
