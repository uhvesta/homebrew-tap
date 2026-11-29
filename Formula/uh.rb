class Uh < Formula
  desc "Semantic code review tool with execution-order DAG and inline type-diff inlays"
  homepage "https://uh.uhvesta.com/"
  version "0.1.8"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/uh/releases/download/v0.1.8/uh-v0.1.8-darwin_arm64.tar.gz"
      sha256 "3564dfa4b7c0efa87a22c795e310ea1266cdc9549b9e11188212e205ae0886f5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/uh/releases/download/v0.1.8/uh-v0.1.8-linux_arm64.tar.gz"
      sha256 "f750e6b0861e33f4e0e35a25aeec93a4a8f1554cb8bd396b17d3c8aa901e7cdf"
    end

    on_intel do
      url "https://github.com/uhvesta/uh/releases/download/v0.1.8/uh-v0.1.8-linux_amd64.tar.gz"
      sha256 "c9ea4f23db53abf875f3ac6502ba04ea61d59a6436b607280482215adc683b04"
    end
  end

  def install
    bin.install "uh"
  end

  test do
    assert_match "uh ", shell_output("#{bin}/uh --version")
  end
end
