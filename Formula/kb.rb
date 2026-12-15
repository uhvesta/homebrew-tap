class Kb < Formula
  desc "Structured markdown knowledge base with statuses, links, history and a web UI"
  homepage "https://github.com/uhvesta/knowledge-base"
  version "0.3.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.1/kb-0.3.1-aarch64-apple-darwin.tar.gz"
      sha256 "f7e8d4784a21469198ef6a5081aca547c5e75537eba6af0418a13334675c5fc8"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.1/kb-0.3.1-x86_64-apple-darwin.tar.gz"
      sha256 "f39829ecfaf761be27d126a6d8f7275fc950fff2483108b4e04f5fec16068674"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.1/kb-0.3.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "1b67cc3c7e42c385f4e6dcb53f91e1b912216f680d5060fb68b592201bce8cf8"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.1/kb-0.3.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c75f499c794059ecf4ae20a39fad436f61d913bd933367cf5f902cd5fb475855"
    end
  end

  def install
    bin.install "kb"
  end

  test do
    assert_match "kb #{version}", shell_output("#{bin}/kb --version")
  end
end
