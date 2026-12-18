class Kb < Formula
  desc "Structured markdown knowledge base with statuses, links, history and a web UI"
  homepage "https://github.com/uhvesta/knowledge-base"
  version "0.3.23"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.23/kb-0.3.23-aarch64-apple-darwin.tar.gz"
      sha256 "38688796c9319cfb64b5b2272a0a6dea648cee8283fdf1099e4df719992fd4e2"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.23/kb-0.3.23-x86_64-apple-darwin.tar.gz"
      sha256 "a6fe11265ae87725f7bf8dad5b309f370ec3dfec6680ed1c496522f02a5bc90e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.23/kb-0.3.23-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "fe89b5f1d814a4e278343b6869246f562e4032f54bef341e0e5f842410f7b2be"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.23/kb-0.3.23-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b20cfbf96e39a49d7a7823534187ca4c18d66c43d8d00428688b1dd64f3223e2"
    end
  end

  def install
    bin.install "kb"
  end

  test do
    assert_match "kb #{version}", shell_output("#{bin}/kb --version")
  end
end
