class Kb < Formula
  desc "Structured markdown knowledge base with statuses, links, history and a web UI"
  homepage "https://github.com/uhvesta/knowledge-base"
  version "0.3.27"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.27/kb-0.3.27-aarch64-apple-darwin.tar.gz"
      sha256 "86507835b20c70737faf34e243119a695c8f226d9052e84f29d2e86140cdc855"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.27/kb-0.3.27-x86_64-apple-darwin.tar.gz"
      sha256 "24f9b7f7ff5650b3932fa9c7b7c0e1a67545408e6ef0025554e2165c8defdd06"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.27/kb-0.3.27-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b7e17a5a09a883442d9bb29b036295f9da97053554c97bd02b2f907244b9867d"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.27/kb-0.3.27-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1f9dba3c9d7e4f358c9b29efb2558bd801683cb734339be7a3c4a65424be438f"
    end
  end

  def install
    bin.install "kb"
  end

  test do
    assert_match "kb #{version}", shell_output("#{bin}/kb --version")
  end
end
