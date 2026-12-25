class Kb < Formula
  desc "Structured markdown knowledge base with statuses, links, history and a web UI"
  homepage "https://github.com/uhvesta/knowledge-base"
  version "0.3.54"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.54/kb-0.3.54-aarch64-apple-darwin.tar.gz"
      sha256 "f3af47843499279e5f0f040ace959c50d1c835171066f4654f8c0cf065a4148f"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.54/kb-0.3.54-x86_64-apple-darwin.tar.gz"
      sha256 "47d2e566cf4b0e955222d0f35d2890470481e31ee993f523f9c2da62877e1e44"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.54/kb-0.3.54-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "fc4d4abb202423acd4aa24a1491dec40da9d44e1a3f807fc70a36b642033a3af"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.54/kb-0.3.54-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "751e449b1b9f47b7ebb72375507fa7bf6392d2dec4d17ec3e9927c06e9c746e0"
    end
  end

  def install
    bin.install "kb"
  end

  test do
    assert_match "kb #{version}", shell_output("#{bin}/kb --version")
  end
end
