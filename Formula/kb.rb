class Kb < Formula
  desc "Structured markdown knowledge base with statuses, links, history and a web UI"
  homepage "https://github.com/uhvesta/knowledge-base"
  version "0.3.26"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.26/kb-0.3.26-aarch64-apple-darwin.tar.gz"
      sha256 "623e88f69a8559d802bdc72c48b99cf57c7e095a98819bbdba24c3f94c64d4d7"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.26/kb-0.3.26-x86_64-apple-darwin.tar.gz"
      sha256 "73a6dcde82ca4603837f5c3a81b3f584f31ad0764fb5137148bc4f8fe321408d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.26/kb-0.3.26-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "83fbb36b9f9094175489348c529c6777b52f5d096eed7ba593e9cc7b0e1345f1"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.26/kb-0.3.26-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0f428e46d2431e531114f80e271898d619e53646d11d9addbb21b310f67be615"
    end
  end

  def install
    bin.install "kb"
  end

  test do
    assert_match "kb #{version}", shell_output("#{bin}/kb --version")
  end
end
