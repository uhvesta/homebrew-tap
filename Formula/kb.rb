class Kb < Formula
  desc "Structured markdown knowledge base with statuses, links, history and a web UI"
  homepage "https://github.com/uhvesta/knowledge-base"
  version "0.3.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.2/kb-0.3.2-aarch64-apple-darwin.tar.gz"
      sha256 "77f3ba7ce7510cc45e2918b14197e3138327542037212c931a2800129daaa42f"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.2/kb-0.3.2-x86_64-apple-darwin.tar.gz"
      sha256 "df303af8f06c4342f3c46d02d0f4f5b716301cdd964ea1aa10ed989d5847a8b4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.2/kb-0.3.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a1cc43b31ecc14cb09f0d92491085b1e11e8ec15ccd3d720ca72f92a60741dcf"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.2/kb-0.3.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5ce93fa0425b12d3afde7bc46eda1299dbdb72e43b9348df025e2ec38bfdc7d2"
    end
  end

  def install
    bin.install "kb"
  end

  test do
    assert_match "kb #{version}", shell_output("#{bin}/kb --version")
  end
end
