class Kb < Formula
  desc "Structured markdown knowledge base with statuses, links, history and a web UI"
  homepage "https://github.com/uhvesta/knowledge-base"
  version "0.2.10"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.2.10/kb-0.2.10-aarch64-apple-darwin.tar.gz"
      sha256 "3373ac6fdf87dd32c25a244a3a444fd0d016e0273addf2c74bd04f03cdca5c93"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.2.10/kb-0.2.10-x86_64-apple-darwin.tar.gz"
      sha256 "4835de0ce8531753d9c28f18703d6a3f417e9f906debf3f71fff0e261cc039b1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.2.10/kb-0.2.10-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "94a753d0255f7e247426740376181aac64aa719e16af1ffe5232c9b0c9f0b250"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.2.10/kb-0.2.10-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a1bedf6fa7edbeb7874f360fb58444d8563cf07ead6abc1a6142f5a2242c6504"
    end
  end

  def install
    bin.install "kb"
  end

  test do
    assert_match "kb #{version}", shell_output("#{bin}/kb --version")
  end
end
