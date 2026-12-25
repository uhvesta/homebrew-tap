class Kb < Formula
  desc "Structured markdown knowledge base with statuses, links, history and a web UI"
  homepage "https://github.com/uhvesta/knowledge-base"
  version "0.3.52"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.52/kb-0.3.52-aarch64-apple-darwin.tar.gz"
      sha256 "a37c5706a254d251dd952b5ba1ec2e9bbee265aab0eb85a2150dac0fc065db68"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.52/kb-0.3.52-x86_64-apple-darwin.tar.gz"
      sha256 "aa69c61909aa2b607b98608a265348ccb0f5141587207e1bf2d845999f196b35"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.52/kb-0.3.52-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5f39c146af184cd36aa3f1443a163489355b1b5da371791229eab1c8267b1620"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.52/kb-0.3.52-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c48602911ecd0fcac4b3d09135c987c55865342112f91890055ea6ea8bcd491f"
    end
  end

  def install
    bin.install "kb"
  end

  test do
    assert_match "kb #{version}", shell_output("#{bin}/kb --version")
  end
end
