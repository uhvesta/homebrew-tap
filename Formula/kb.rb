class Kb < Formula
  desc "Structured markdown knowledge base with statuses, links, history and a web UI"
  homepage "https://github.com/uhvesta/knowledge-base"
  version "0.3.42"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.42/kb-0.3.42-aarch64-apple-darwin.tar.gz"
      sha256 "4fdbb3aaad4e2d77d53069e443a3093f6637ce834f421fe8e753fec2a0dc24cc"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.42/kb-0.3.42-x86_64-apple-darwin.tar.gz"
      sha256 "6b30c1d9da27e286507623a5881e1d2f352937806486798e87b09ef992c4f0e1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.42/kb-0.3.42-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b2815a65fb3b70a0f537335931a55e5c81b7387d886fc72af81ba68d2d540fc9"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.42/kb-0.3.42-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "80cd9ca5ea946d1f9666bb868cb0698be3d6598c6efe1a8338832fb614919cb3"
    end
  end

  def install
    bin.install "kb"
  end

  test do
    assert_match "kb #{version}", shell_output("#{bin}/kb --version")
  end
end
