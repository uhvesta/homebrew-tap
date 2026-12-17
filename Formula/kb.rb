class Kb < Formula
  desc "Structured markdown knowledge base with statuses, links, history and a web UI"
  homepage "https://github.com/uhvesta/knowledge-base"
  version "0.3.9"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.9/kb-0.3.9-aarch64-apple-darwin.tar.gz"
      sha256 "2d260e850d7554117810e933b68742ccc5d11c7b672c6965e4fd317bc1619dea"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.9/kb-0.3.9-x86_64-apple-darwin.tar.gz"
      sha256 "dbebfcaada55dd8d8662ca7d1882dc2247d3412cac856a11a895a9f723c86e39"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.9/kb-0.3.9-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5ab1c52edf1fd3fcfe4720e805f528bb04b7850a6dfebd46be37eb71c318debb"
    end

    on_intel do
      url "https://github.com/uhvesta/knowledge-base/releases/download/v0.3.9/kb-0.3.9-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "94d7433a35561de2aff24e01d4122d9bac21f3272b96248589aba23f3fb2f9af"
    end
  end

  def install
    bin.install "kb"
  end

  test do
    assert_match "kb #{version}", shell_output("#{bin}/kb --version")
  end
end
