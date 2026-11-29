class Uh < Formula
  desc "Semantic code review tool with execution-order DAG and inline type-diff inlays"
  homepage "https://uh.uhvesta.com/"
  version "0.1.6"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/uh/releases/download/v0.1.6/uh-v0.1.6-darwin_arm64.tar.gz"
      sha256 "71a2dea10bf25e52c54a4459bd868ae341c1dc0d7820a9e636c32110508fd9df"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/uh/releases/download/v0.1.6/uh-v0.1.6-linux_arm64.tar.gz"
      sha256 "31382d5d6cbd491ec695bfb31e2386570dc69c59474539b78f4985293d1f63ae"
    end

    on_intel do
      url "https://github.com/uhvesta/uh/releases/download/v0.1.6/uh-v0.1.6-linux_amd64.tar.gz"
      sha256 "bdba920831ec8e7caaa4f4a63c346ae59f03f0db2f3d33bc65f444e33a20f5f3"
    end
  end

  def install
    bin.install "uh"
  end

  test do
    assert_match "uh ", shell_output("#{bin}/uh --version")
  end
end
