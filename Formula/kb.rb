class Kb < Formula
  desc "Structured markdown knowledge base with statuses, links, history and a web UI"
  homepage "https://github.com/uhvesta/knowledge-base"
  version "0.3.51"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.51/kb-0.3.51-aarch64-apple-darwin.tar.gz"
      sha256 "fc740bd2d0909b4a8b1b534e4eb8f94416fd10902a5ac33326c61943145d4385"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.51/kb-0.3.51-x86_64-apple-darwin.tar.gz"
      sha256 "1fb73be39ee585a27648666a0f779786a3e3ca528aba7ba572088fe393e021fc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.51/kb-0.3.51-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "80d50d34ae2eb726a9542cc1f29048d034d59f4e3653cff88f9132fd93b7e53a"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.51/kb-0.3.51-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2cac264085a6eea4aa91a5248dd396298fb4bf64b7fed4e0154c9af15dd5a17e"
    end
  end

  def install
    bin.install "kb"
  end

  test do
    assert_match "kb #{version}", shell_output("#{bin}/kb --version")
  end
end
