class Uh < Formula
  desc "Semantic code review tool with execution-order DAG and inline type-diff inlays"
  homepage "https://uh.uhvesta.com/"
  version "0.1.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/uh/releases/download/v0.1.2/uh-v0.1.2-darwin_arm64.tar.gz"
      sha256 "67551fa45c8cb97b96bcd887575599ae5b033f02812c1c449844482d04daf1b5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/uh/releases/download/v0.1.2/uh-v0.1.2-linux_arm64.tar.gz"
      sha256 "738f9f1ed66bd6ec7de04264eab5424aa129f2b06fe09458476e46fd66c074cd"
    end

    on_intel do
      url "https://github.com/uhvesta/uh/releases/download/v0.1.2/uh-v0.1.2-linux_amd64.tar.gz"
      sha256 "68077dd93f1c167a56013494009e7ef64ec0537efdbd938a6427b4fe54da1aff"
    end
  end

  def install
    bin.install "uh"
  end

  test do
    assert_match "uh ", shell_output("#{bin}/uh --version")
  end
end
