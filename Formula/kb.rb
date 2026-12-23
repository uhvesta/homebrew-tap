class Kb < Formula
  desc "Structured markdown knowledge base with statuses, links, history and a web UI"
  homepage "https://github.com/uhvesta/knowledge-base"
  version "0.3.43"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.43/kb-0.3.43-aarch64-apple-darwin.tar.gz"
      sha256 "c9ce5bf96f3ccb64810abd6649840705c9a501b3edc063d35ffd3de1fc7dbcd9"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.43/kb-0.3.43-x86_64-apple-darwin.tar.gz"
      sha256 "647e52c9fbcd6ce84e85e34d90985ad7005ce30e819b50332fa158cc7791aae0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.43/kb-0.3.43-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "da3d592cc797c944cb3bf3aace6828f3880932cc5eea53a88fdcb6b23d2db64c"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.43/kb-0.3.43-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "113f2e5507286f1c4b6b20f1ef7559c6394b4a81aeb5e8bc984ebce7038d8af7"
    end
  end

  def install
    bin.install "kb"
  end

  test do
    assert_match "kb #{version}", shell_output("#{bin}/kb --version")
  end
end
