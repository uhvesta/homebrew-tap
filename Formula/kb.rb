class Kb < Formula
  desc "Structured markdown knowledge base with statuses, links, history and a web UI"
  homepage "https://github.com/uhvesta/knowledge-base"
  version "0.2.7"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.2.7/kb-0.2.7-aarch64-apple-darwin.tar.gz"
      sha256 "2eae1b14014d4a49556862059590ac218b03d3115933636acec05efb9d612959"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.2.7/kb-0.2.7-x86_64-apple-darwin.tar.gz"
      sha256 "5ecc136f071986c56b6806f1468f7b22b85b61a9e997a4f5f0ebde738fdde8f6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.2.7/kb-0.2.7-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "62c916a616ff096aca56cb3565f64b19586820932cc3ea2d50663a1ab5b2ea6e"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.2.7/kb-0.2.7-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e19a647f7d5fa4ef2de0b227e3964acdc6147b45a1236cfdf621b2ae9cae0cd7"
    end
  end

  def install
    bin.install "kb"
  end

  test do
    assert_match "kb #{version}", shell_output("#{bin}/kb --version")
  end
end
