class Kb < Formula
  desc "Structured markdown knowledge base with statuses, links, history and a web UI"
  homepage "https://github.com/uhvesta/knowledge-base"
  version "0.3.46"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.46/kb-0.3.46-aarch64-apple-darwin.tar.gz"
      sha256 "1e4e7381298c7644a1f0279d6c94e3848dcb0d2b3e57630ebecbfac3c6c79e3a"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.46/kb-0.3.46-x86_64-apple-darwin.tar.gz"
      sha256 "9270fe42509a81679bdca01edfc51a5fd6e53b1de5d89d67e908d7bd1928bf70"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.46/kb-0.3.46-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "df991713ee237a7f9fc4abd72abca349aecd9f5158c5e955b7f0c8a4f1a520c6"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.46/kb-0.3.46-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2f5beb26598c94abe252260df907e8253350f8b9fafe14674908d4bc5786a977"
    end
  end

  def install
    bin.install "kb"
  end

  test do
    assert_match "kb #{version}", shell_output("#{bin}/kb --version")
  end
end
