class Kb < Formula
  desc "Structured markdown knowledge base with statuses, links, history and a web UI"
  homepage "https://github.com/uhvesta/knowledge-base"
  version "0.3.35"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.35/kb-0.3.35-aarch64-apple-darwin.tar.gz"
      sha256 "ddcdb70e29c376316ee14003416b8c6ca447266bcb1ad97fc4e560ce64e4d1f2"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.35/kb-0.3.35-x86_64-apple-darwin.tar.gz"
      sha256 "0212ec036ff65d1d03f5b936bc5e6978e3227542b2d847efe67e2c2b1e0408eb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.35/kb-0.3.35-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3626fd6c31a4d5f9a0cd0272c5933ac51dda722fbc7b409bb9273418a753f992"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.35/kb-0.3.35-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "aaabc08a5b6fad4f3a215cd6ac44b8bc5afc6823c1903d6572b1c43faa54f6db"
    end
  end

  def install
    bin.install "kb"
  end

  test do
    assert_match "kb #{version}", shell_output("#{bin}/kb --version")
  end
end
