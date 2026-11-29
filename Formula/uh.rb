class Uh < Formula
  desc "Semantic code review tool with execution-order DAG and inline type-diff inlays"
  homepage "https://uh.uhvesta.com/"
  version "0.1.5"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/uh/releases/download/v0.1.5/uh-v0.1.5-darwin_arm64.tar.gz"
      sha256 "be1b39ed4a4ed5e97a4ef44b65aab44d8b512b4578976eb4f7346df4fcaee6df"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/uh/releases/download/v0.1.5/uh-v0.1.5-linux_arm64.tar.gz"
      sha256 "bc8ee8766300c6a9da30f7816ce753e39de0275fd101fc8c40a00782ecdb37f9"
    end

    on_intel do
      url "https://github.com/uhvesta/uh/releases/download/v0.1.5/uh-v0.1.5-linux_amd64.tar.gz"
      sha256 "eb903d8a28952ba8d3e79b25d50db584eaba61a03b969cd3bc0172c32263c9f1"
    end
  end

  def install
    bin.install "uh"
  end

  test do
    assert_match "uh ", shell_output("#{bin}/uh --version")
  end
end
