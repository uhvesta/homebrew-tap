class Uh < Formula
  desc "Semantic code review tool with execution-order DAG and inline type-diff inlays"
  homepage "https://uh.uhvesta.com/"
  version "0.1.10"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/uh/releases/download/v0.1.10/uh-v0.1.10-darwin_arm64.tar.gz"
      sha256 "5f484fa87d615258b2dd728a4afc996499a04fb765c0c08df2d6bdeb948cae0d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/uh/releases/download/v0.1.10/uh-v0.1.10-linux_arm64.tar.gz"
      sha256 "d4534aa45b5667d0c0b811532cb23afa98bbbd1ccf1f336d646ab7525b643598"
    end

    on_intel do
      url "https://github.com/uhvesta/uh/releases/download/v0.1.10/uh-v0.1.10-linux_amd64.tar.gz"
      sha256 "7077f4e4004abcd291eba98ab341a88dc565cc9c0dd01062151ae8455e5e12b8"
    end
  end

  def install
    bin.install "uh"
  end

  test do
    assert_match "uh ", shell_output("#{bin}/uh --version")
  end
end
