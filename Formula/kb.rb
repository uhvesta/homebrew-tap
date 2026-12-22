class Kb < Formula
  desc "Structured markdown knowledge base with statuses, links, history and a web UI"
  homepage "https://github.com/uhvesta/knowledge-base"
  version "0.3.33"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.33/kb-0.3.33-aarch64-apple-darwin.tar.gz"
      sha256 "f2a006d563b72b64dd6e98fb31a6ce7edba3cec70a65116b25023b5d59a7cdd4"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.33/kb-0.3.33-x86_64-apple-darwin.tar.gz"
      sha256 "97a66d1a01c0a4c072b91b6709c3dee423efbe912f3f7c00c17c52463956b1d2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.33/kb-0.3.33-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7297893fdaa0df4844dbcdd04b553140291f9b454b91a5a4cd1e183b94f7e84f"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.33/kb-0.3.33-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ac13d85d499eb0abd0a2cb676b1397969f273f882e8ddf780dd28b09c9997f06"
    end
  end

  def install
    bin.install "kb"
  end

  test do
    assert_match "kb #{version}", shell_output("#{bin}/kb --version")
  end
end
