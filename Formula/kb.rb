class Kb < Formula
  desc "Structured markdown knowledge base with statuses, links, history and a web UI"
  homepage "https://github.com/uhvesta/knowledge-base"
  version "0.3.40"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.40/kb-0.3.40-aarch64-apple-darwin.tar.gz"
      sha256 "72c19f26bca7878f4d0d93fcfdae0460227c4114936bb4baf35a206a4eff06e3"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.40/kb-0.3.40-x86_64-apple-darwin.tar.gz"
      sha256 "d20f0ade69f4d5b31215ebd730f91eb68f04edd958bb1643ca8c52a5b6d62385"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.40/kb-0.3.40-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "861de7b56f10a85dd99199176ae2c30550117de41fc3186d256fce87ae57462c"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.40/kb-0.3.40-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a075493734651330d3ef73d7b6a0b8dcade73a8da75dbfb95f232186d4186745"
    end
  end

  def install
    bin.install "kb"
  end

  test do
    assert_match "kb #{version}", shell_output("#{bin}/kb --version")
  end
end
