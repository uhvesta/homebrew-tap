class Kb < Formula
  desc "Structured markdown knowledge base with statuses, links, history and a web UI"
  homepage "https://github.com/uhvesta/knowledge-base"
  version "0.3.17"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.17/kb-0.3.17-aarch64-apple-darwin.tar.gz"
      sha256 "5acb0144d1d34cb37a025361d0e54a162b32833e9b5b4efdf8c3f5059667d08e"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.17/kb-0.3.17-x86_64-apple-darwin.tar.gz"
      sha256 "d203b8b06a7abf19dabfba3100276b9bf9cc9930f97752246c7183a44b78f9ab"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.17/kb-0.3.17-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a61d1dc16c3fd0d6b668a3e83d6c8f6023b4975be1baae07004e0b50092db4a6"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.17/kb-0.3.17-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "73e2de3a49767cf5d96fb1beca357e789e534fcc3bd49ec5ec728915836c034b"
    end
  end

  def install
    bin.install "kb"
  end

  test do
    assert_match "kb #{version}", shell_output("#{bin}/kb --version")
  end
end
