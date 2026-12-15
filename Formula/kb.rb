class Kb < Formula
  desc "Structured markdown knowledge base with statuses, links, history and a web UI"
  homepage "https://github.com/uhvesta/knowledge-base"
  version "0.2.11"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.2.11/kb-0.2.11-aarch64-apple-darwin.tar.gz"
      sha256 "e1951b647d438e51e940b6c29a09936a73b034c25060352676cf343ef97c5523"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.2.11/kb-0.2.11-x86_64-apple-darwin.tar.gz"
      sha256 "aabcbe806b9328619f8e8b37ef3bfa84812760320742fe4ee63ebadbe6a0da0d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.2.11/kb-0.2.11-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "341b02d26c66b8cc0be976056f82fa0600c7ed029ebc2d1952d8d498c321df29"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.2.11/kb-0.2.11-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "474c939119b194d41e7da65221a8b8f37ecc1859d8c093643a4394ad576db23e"
    end
  end

  def install
    bin.install "kb"
  end

  test do
    assert_match "kb #{version}", shell_output("#{bin}/kb --version")
  end
end
