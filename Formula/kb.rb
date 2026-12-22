class Kb < Formula
  desc "Structured markdown knowledge base with statuses, links, history and a web UI"
  homepage "https://github.com/uhvesta/knowledge-base"
  version "0.3.30"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.30/kb-0.3.30-aarch64-apple-darwin.tar.gz"
      sha256 "e11f312eed33493899ea2a37cff47dc781ae0c4616e943c7a991ca9063f4cb17"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.30/kb-0.3.30-x86_64-apple-darwin.tar.gz"
      sha256 "f282fd0782a9b43a820dee5112b253b94e38f9d998e507080e1837847b5501fb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.30/kb-0.3.30-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9426ad351aa52b2ca22625c4da2c47ac81d284ca9f697ed40b12f2a9649245b4"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.30/kb-0.3.30-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3938e3755bcc15026295ff2df1f11cca08b977c9116de3868478c9b5c95c6942"
    end
  end

  def install
    bin.install "kb"
  end

  test do
    assert_match "kb #{version}", shell_output("#{bin}/kb --version")
  end
end
