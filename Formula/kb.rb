class Kb < Formula
  desc "Structured markdown knowledge base with statuses, links, history and a web UI"
  homepage "https://github.com/uhvesta/knowledge-base"
  version "0.3.56"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.56/kb-0.3.56-aarch64-apple-darwin.tar.gz"
      sha256 "1daa055a1284281efa393b043c3387c25a44689a4bf539037ea7c02f8c82e098"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.56/kb-0.3.56-x86_64-apple-darwin.tar.gz"
      sha256 "080a2747c515131062df28fad4c1cfb07303d6e6c8a411ba8fdff14ea73839f6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.56/kb-0.3.56-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f70a98def3f45c405588fe358f73f3028506eca4158453fd934a7ef0bd0d7cc5"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.56/kb-0.3.56-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5780199bee57c371a7edacb5d41140400e741df971f548e5bbbb3f1fe57bbfc4"
    end
  end

  def install
    bin.install "kb"
  end

  test do
    assert_match "kb #{version}", shell_output("#{bin}/kb --version")
  end
end
