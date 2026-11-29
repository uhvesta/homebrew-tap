class Uh < Formula
  desc "Semantic code review tool with execution-order DAG and inline type-diff inlays"
  homepage "https://uh.uhvesta.com/"
  version "0.1.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/uh/releases/download/v0.1.3/uh-v0.1.3-darwin_arm64.tar.gz"
      sha256 "c3c364c545dc60e8722a39ecb3190b67eace9cc60ae9027b991c51203f757a9e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/uh/releases/download/v0.1.3/uh-v0.1.3-linux_arm64.tar.gz"
      sha256 "ecea91b2424b7f8f6c65a6bfb1460100eb676c459d82ece7fcf1648f97d33447"
    end

    on_intel do
      url "https://github.com/uhvesta/uh/releases/download/v0.1.3/uh-v0.1.3-linux_amd64.tar.gz"
      sha256 "85f44cec90bac697f2fe39bdf98f689c51658f1e002957fe8e6cb386423172b1"
    end
  end

  def install
    bin.install "uh"
  end

  test do
    assert_match "uh ", shell_output("#{bin}/uh --version")
  end
end
