class Uh < Formula
  desc "Semantic code review tool with execution-order DAG and inline type-diff inlays"
  homepage "https://uh.uhvesta.com/"
  version "0.1.12"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/uh/releases/download/v0.1.12/uh-v0.1.12-darwin_arm64.tar.gz"
      sha256 "e742cc2b936ae554588b57b0d793fdf739f013b41d68e1d0e9819649a7c733ff"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/uh/releases/download/v0.1.12/uh-v0.1.12-linux_arm64.tar.gz"
      sha256 "1e9e6ec5cf9027ce34b904ff1f8210e776e5b0cb177d44967013a316b887c17a"
    end

    on_intel do
      url "https://github.com/uhvesta/uh/releases/download/v0.1.12/uh-v0.1.12-linux_amd64.tar.gz"
      sha256 "9ae58f275d3dbc68b71e6fbd5c5e9ec935bf9c657f230d68974a5873f23ac5c2"
    end
  end

  def install
    bin.install "uh"
  end

  test do
    assert_match "uh ", shell_output("#{bin}/uh --version")
  end
end
