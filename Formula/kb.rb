class Kb < Formula
  desc "Structured markdown knowledge base with statuses, links, history and a web UI"
  homepage "https://github.com/uhvesta/knowledge-base"
  version "0.3.10"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.10/kb-0.3.10-aarch64-apple-darwin.tar.gz"
      sha256 "a89bc6741a3cac19f3b89ad3ba7c1ef4a28815aa6e8a0e58169e05236774ab35"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.10/kb-0.3.10-x86_64-apple-darwin.tar.gz"
      sha256 "8c9d852773d4676ebf5b0c9c9935363a092addf57e29cf6926cc67b9013ca6a8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.10/kb-0.3.10-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "bd08f9578b0e608fb619daa583294d14c9a246d97e08161628032ff9cc4bed6f"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.10/kb-0.3.10-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "51c3284bdb6e26a1a42ab8dc0f470a42d25e28bf337d5c8081abfeb3715e7280"
    end
  end

  def install
    bin.install "kb"
  end

  test do
    assert_match "kb #{version}", shell_output("#{bin}/kb --version")
  end
end
