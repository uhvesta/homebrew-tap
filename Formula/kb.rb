class Kb < Formula
  desc "Structured markdown knowledge base with statuses, links, history and a web UI"
  homepage "https://github.com/uhvesta/knowledge-base"
  version "0.3.3"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.3/kb-0.3.3-aarch64-apple-darwin.tar.gz"
      sha256 "abec6fe75c5d9eff44e08fcb36bdb7287d1930b32388916fd135d757bedb5163"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.3/kb-0.3.3-x86_64-apple-darwin.tar.gz"
      sha256 "29153552bffe57394944729b87fd7d39268f31d791264f660ed83da36103ee45"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.3/kb-0.3.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "51ff3f5668693869e02bd415df48e47ebcbdb0f604f665e74e3f4e641042ca56"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.3/kb-0.3.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "99cdf9e7e4e3e5c5cbee5fd087da4a98a8a77b6707f813dd087a8b99632c6aff"
    end
  end

  def install
    bin.install "kb"
  end

  test do
    assert_match "kb #{version}", shell_output("#{bin}/kb --version")
  end
end
