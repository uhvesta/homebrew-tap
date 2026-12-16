class Kb < Formula
  desc "Structured markdown knowledge base with statuses, links, history and a web UI"
  homepage "https://github.com/uhvesta/knowledge-base"
  version "0.3.5"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.5/kb-0.3.5-aarch64-apple-darwin.tar.gz"
      sha256 "c52396bc20eecce2570734ada0801c81f6ea077ed398a5a0777392751e8e1469"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.5/kb-0.3.5-x86_64-apple-darwin.tar.gz"
      sha256 "f14b807b9b860184d12902d74208deccc6732744598d8b1da18daae2bfc52c20"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.5/kb-0.3.5-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "75c1fdf22c866d0a7a55646686727af8718501e0b1e4f49499081f217eaf3283"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.5/kb-0.3.5-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1971e2440c66e4f9ace31d87b815b7ce5e8cc2093831824f11f5ea133aa8b005"
    end
  end

  def install
    bin.install "kb"
  end

  test do
    assert_match "kb #{version}", shell_output("#{bin}/kb --version")
  end
end
