class Kb < Formula
  desc "Structured markdown knowledge base with statuses, links, history and a web UI"
  homepage "https://github.com/uhvesta/knowledge-base"
  version "0.3.37"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.37/kb-0.3.37-aarch64-apple-darwin.tar.gz"
      sha256 "eb621f5614c38270a9e333b273919ed9593aefaf11d039a1f18b0eabbadd523c"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.37/kb-0.3.37-x86_64-apple-darwin.tar.gz"
      sha256 "2eea38cbc6916189741c278da72e1a652f47f210436dea09e9e6a7c54c4504e0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.37/kb-0.3.37-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "733c6aa769b8ffc20d0dd3022892ca4576206a320b2499f95e42ed9270ce0112"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.37/kb-0.3.37-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "16a28c3c1947b2480c1230c947fc339330f00d83b40868ae69c8865fb08c63bc"
    end
  end

  def install
    bin.install "kb"
  end

  test do
    assert_match "kb #{version}", shell_output("#{bin}/kb --version")
  end
end
