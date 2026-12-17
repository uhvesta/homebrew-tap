class Kb < Formula
  desc "Structured markdown knowledge base with statuses, links, history and a web UI"
  homepage "https://github.com/uhvesta/knowledge-base"
  version "0.3.11"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.11/kb-0.3.11-aarch64-apple-darwin.tar.gz"
      sha256 "f5049ba89ee67c3288340d457f5a01beb768e6def975739467b743fa081a9991"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.11/kb-0.3.11-x86_64-apple-darwin.tar.gz"
      sha256 "7b7fa400a7916a7741d121c557739adef91f6910879ca8ac92a4d0c470b5276e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.11/kb-0.3.11-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ceb3e0ab18e190f2ee8d011e29bb28f1bd8ac15e890791589b759256d267a6d7"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.11/kb-0.3.11-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1fb1a9eef9c245a7c49debcc864d64a2f1095c56bf39618099d6d037ff218e00"
    end
  end

  def install
    bin.install "kb"
  end

  test do
    assert_match "kb #{version}", shell_output("#{bin}/kb --version")
  end
end
