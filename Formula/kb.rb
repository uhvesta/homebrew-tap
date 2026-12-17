class Kb < Formula
  desc "Structured markdown knowledge base with statuses, links, history and a web UI"
  homepage "https://github.com/uhvesta/knowledge-base"
  version "0.3.12"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.12/kb-0.3.12-aarch64-apple-darwin.tar.gz"
      sha256 "59dbcf3cb0cb6b3775169a8cf3ca484cdd7d70a6348a1c1f23593cd9e33f5c7c"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.12/kb-0.3.12-x86_64-apple-darwin.tar.gz"
      sha256 "7d697ffa5a19a039e7ef42e9e626c350638fc653b81cd9e21c4a2100a2508999"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.12/kb-0.3.12-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "10c520e1c91070d8ca959f53be80dc7e70c832078a7c6668843c5ca90a37c3e0"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.12/kb-0.3.12-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a984586cfe76420b73ea4b8a3cca6ee567eb0037d67636461d899563ceff977d"
    end
  end

  def install
    bin.install "kb"
  end

  test do
    assert_match "kb #{version}", shell_output("#{bin}/kb --version")
  end
end
