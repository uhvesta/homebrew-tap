class Kb < Formula
  desc "Structured markdown knowledge base with statuses, links, history and a web UI"
  homepage "https://github.com/uhvesta/knowledge-base"
  version "0.2.3"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.2.3/kb-0.2.3-aarch64-apple-darwin.tar.gz"
      sha256 "42231d17522a61313c7a7c31944718417b11cfc22fd5d8d8e1e5a12e9d348f14"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.2.3/kb-0.2.3-x86_64-apple-darwin.tar.gz"
      sha256 "38a5ee564405cca9db2eb98474df2155b82b9afb7289eb7cfeebcc5b4c611007"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.2.3/kb-0.2.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "cae92eaaab8d487b4b227dc02a8d35024f1cf7ae8ce630c835f58bd35b447132"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.2.3/kb-0.2.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5e237bc9c5ff71d455513cc46f297622fa1ee15d153f6a656b1baeda6405f07a"
    end
  end

  def install
    bin.install "kb"
  end

  test do
    assert_match "kb #{version}", shell_output("#{bin}/kb --version")
  end
end
