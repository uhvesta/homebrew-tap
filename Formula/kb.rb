class Kb < Formula
  desc "Structured markdown knowledge base with statuses, links, history and a web UI"
  homepage "https://github.com/uhvesta/knowledge-base"
  version "0.3.50"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.50/kb-0.3.50-aarch64-apple-darwin.tar.gz"
      sha256 "d48513ade7a0e0e84a5d291c9a6c047d4f4059dec540879635b2f933f5667a6f"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.50/kb-0.3.50-x86_64-apple-darwin.tar.gz"
      sha256 "b8e8381d70f796bccccce30faf4f77199c44c2cf8d79fd8aa61482ddd0b9a962"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.50/kb-0.3.50-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "6b0f368b00e09308f76ebb2e26391248598c8fa3e77d97a8b98c951e3ee2c585"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.50/kb-0.3.50-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "80149dc112835c4c5e01142109e2c224b87477d0806d3b7628079fdf3341c892"
    end
  end

  def install
    bin.install "kb"
  end

  test do
    assert_match "kb #{version}", shell_output("#{bin}/kb --version")
  end
end
