class Kb < Formula
  desc "Structured markdown knowledge base with statuses, links, history and a web UI"
  homepage "https://github.com/uhvesta/knowledge-base"
  version "0.3.39"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.39/kb-0.3.39-aarch64-apple-darwin.tar.gz"
      sha256 "252e52b52d5a9f610e4f37454d2a8f2af5b3fdc870a97293c5b77014fd6f8154"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.39/kb-0.3.39-x86_64-apple-darwin.tar.gz"
      sha256 "622ab9b95ae16d976be444e80fc3435e8e9909368d48afcae83bef24cc5f0460"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.39/kb-0.3.39-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "61410744fc5f7e37e7984b930deccd03acc80d5153391186672be1ce20bbc07f"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.39/kb-0.3.39-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "be190df2d86dada933560d4e5d44bd0042b43bda6a445515ae1ecd421feae4e5"
    end
  end

  def install
    bin.install "kb"
  end

  test do
    assert_match "kb #{version}", shell_output("#{bin}/kb --version")
  end
end
