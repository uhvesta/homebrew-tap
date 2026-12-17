class Kb < Formula
  desc "Structured markdown knowledge base with statuses, links, history and a web UI"
  homepage "https://github.com/uhvesta/knowledge-base"
  version "0.3.19"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.19/kb-0.3.19-aarch64-apple-darwin.tar.gz"
      sha256 "d5a3dafe14300fe5e0fc773a0b23026a255f40d62c0bb824925251a7331e21e8"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.19/kb-0.3.19-x86_64-apple-darwin.tar.gz"
      sha256 "4ff35e6c18e414896da6334cd15d7e2d404f7f142930367826b7f387cf83b418"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.19/kb-0.3.19-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8ae3569c12af227947b0db222db22954e1a7ea1b2fe76e09c5aea5238c610303"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.19/kb-0.3.19-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b78976eb3a5570ded2cf2b6a190123e8efe578ba3574294f3a646bd9ccfb5c01"
    end
  end

  def install
    bin.install "kb"
  end

  test do
    assert_match "kb #{version}", shell_output("#{bin}/kb --version")
  end
end
