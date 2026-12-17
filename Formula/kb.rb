class Kb < Formula
  desc "Structured markdown knowledge base with statuses, links, history and a web UI"
  homepage "https://github.com/uhvesta/knowledge-base"
  version "0.3.14"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.14/kb-0.3.14-aarch64-apple-darwin.tar.gz"
      sha256 "f17e70eab8c365c30f49d4b05ebd91f1bbf9db94d911f3b4b511e67ae7f908dd"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.14/kb-0.3.14-x86_64-apple-darwin.tar.gz"
      sha256 "a82e40a07d8a8c1d18f22a3fee8bc4a49036774f7b022af0523662e6f41966b9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.14/kb-0.3.14-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "00879b323ab9caa2964399753f786b51d873533d3e26659b9b6faaa7965af9a5"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.14/kb-0.3.14-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "727a7e85581d4209683809d034011fe7baaa3b7e3dbd4db1aeaaf86aa6656c13"
    end
  end

  def install
    bin.install "kb"
  end

  test do
    assert_match "kb #{version}", shell_output("#{bin}/kb --version")
  end
end
