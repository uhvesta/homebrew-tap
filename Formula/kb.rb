class Kb < Formula
  desc "Structured markdown knowledge base with statuses, links, history and a web UI"
  homepage "https://github.com/uhvesta/knowledge-base"
  version "0.3.47"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.47/kb-0.3.47-aarch64-apple-darwin.tar.gz"
      sha256 "fbfba9650bb9ff540a5991ec1dc871f6dd4812cd5f64fd8b9d0caba4e5144104"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.47/kb-0.3.47-x86_64-apple-darwin.tar.gz"
      sha256 "8c38a5256f2e7bc1ca6b6e53bca427c6fc5a451da517ee45576f410cb6ef7d57"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.47/kb-0.3.47-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0f5727c07d22e83fea24b52c577b39d5636e35fefc9449e039e59d128a19c892"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.47/kb-0.3.47-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "165830f37cd9859d78bdad641dabacc1fa80a12369e29cd15bc525ed2a0d0066"
    end
  end

  def install
    bin.install "kb"
  end

  test do
    assert_match "kb #{version}", shell_output("#{bin}/kb --version")
  end
end
