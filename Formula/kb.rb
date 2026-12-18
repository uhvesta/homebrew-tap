class Kb < Formula
  desc "Structured markdown knowledge base with statuses, links, history and a web UI"
  homepage "https://github.com/uhvesta/knowledge-base"
  version "0.3.21"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.21/kb-0.3.21-aarch64-apple-darwin.tar.gz"
      sha256 "cc26cad941bf2cc03895acd82766a3ce75d7a681ed2eca797ed596d161a5c521"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.21/kb-0.3.21-x86_64-apple-darwin.tar.gz"
      sha256 "9f40b7cb8e4da397283a1eb7f622d55b0ebcb90ec90134cc9e4bee7c716e4894"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.21/kb-0.3.21-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "eafbe1d502a80b82b19d710519b7b90953068f3926f34fa507aa55ec2617165e"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.21/kb-0.3.21-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a7e3df26b16248c0664b7b21ca6eb95aa0d7cd48f176152bbff9d588444cbbbc"
    end
  end

  def install
    bin.install "kb"
  end

  test do
    assert_match "kb #{version}", shell_output("#{bin}/kb --version")
  end
end
