class Kb < Formula
  desc "Structured markdown knowledge base with statuses, links, history and a web UI"
  homepage "https://github.com/uhvesta/knowledge-base"
  version "0.2.5"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.2.5/kb-0.2.5-aarch64-apple-darwin.tar.gz"
      sha256 "2ed10481956557de5134056f64112b2cf47cf37f71c798832ec1e76113620a7f"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.2.5/kb-0.2.5-x86_64-apple-darwin.tar.gz"
      sha256 "7f6b60f7bcd2a34f22b092e112c23d7579f99162c0f61a76a3d9e5e554f7d7e9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.2.5/kb-0.2.5-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d0fc88f648a0a74522eb139528ec75c1ad5c535f2d42599cd88e9dc1ee72b1a6"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.2.5/kb-0.2.5-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "23b73ce100bbdcb4cd7c61cd5bebba3b9d5ba54c4715dffe43d73aa9d10a6da6"
    end
  end

  def install
    bin.install "kb"
  end

  test do
    assert_match "kb #{version}", shell_output("#{bin}/kb --version")
  end
end
