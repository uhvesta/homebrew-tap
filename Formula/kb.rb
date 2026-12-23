class Kb < Formula
  desc "Structured markdown knowledge base with statuses, links, history and a web UI"
  homepage "https://github.com/uhvesta/knowledge-base"
  version "0.3.48"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.48/kb-0.3.48-aarch64-apple-darwin.tar.gz"
      sha256 "2f1a51c8e3648ea1ff8cb9405c857a0d02caba9a4902f037d04e80df5d66b1c5"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.48/kb-0.3.48-x86_64-apple-darwin.tar.gz"
      sha256 "b5c7cf7bb7ab22e67e4be3d81a011ef94f9287377a5a51ae1ea4c577acf09c03"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.48/kb-0.3.48-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0d21217faad4feb98f3b46de879884cd57fe9126da89e93f35fb3463faa60392"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.48/kb-0.3.48-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e09449d0553e7b243469116d14aab5592c143d9a07c20767ceb70873b02570c7"
    end
  end

  def install
    bin.install "kb"
  end

  test do
    assert_match "kb #{version}", shell_output("#{bin}/kb --version")
  end
end
