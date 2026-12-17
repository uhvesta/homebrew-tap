class Kb < Formula
  desc "Structured markdown knowledge base with statuses, links, history and a web UI"
  homepage "https://github.com/uhvesta/knowledge-base"
  version "0.3.13"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.13/kb-0.3.13-aarch64-apple-darwin.tar.gz"
      sha256 "2cf78d6263653fdf096211d7c28a37d245c7465c6d8862eb53bc2523c259b4a8"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.13/kb-0.3.13-x86_64-apple-darwin.tar.gz"
      sha256 "b813711d6c45f78e696292c87ece2ed6fdb7d10e859f7ea0f1aa84357594c6a4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.13/kb-0.3.13-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f14c8c2ec723194d276a9218e6ff6ac6a24a50fce13d6e9d5d53d0e5a70c67e3"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.13/kb-0.3.13-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5b0222a8798e6973ca6e51bd8bd93d898f643318246308427919a6c05d512a93"
    end
  end

  def install
    bin.install "kb"
  end

  test do
    assert_match "kb #{version}", shell_output("#{bin}/kb --version")
  end
end
