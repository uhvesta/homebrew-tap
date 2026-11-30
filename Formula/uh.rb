class Uh < Formula
  desc "Semantic code review tool with execution-order DAG and inline type-diff inlays"
  homepage "https://uh.uhvesta.com/"
  version "0.1.9"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/uh/releases/download/v0.1.9/uh-v0.1.9-darwin_arm64.tar.gz"
      sha256 "bdfa3f51d0af62ef1017ab6a7947778d63e1cb2654ee68d95d544925a38adac9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/uh/releases/download/v0.1.9/uh-v0.1.9-linux_arm64.tar.gz"
      sha256 "6d16bd07922cd389d9be468edb8b4823e5722e6d6bf0b16b9e9678f3c8065085"
    end

    on_intel do
      url "https://github.com/uhvesta/uh/releases/download/v0.1.9/uh-v0.1.9-linux_amd64.tar.gz"
      sha256 "54c331ba06a2b6eb234fad3b73cf4a97e470c96fd365ebaff3580310ae5df27c"
    end
  end

  def install
    bin.install "uh"
  end

  test do
    assert_match "uh ", shell_output("#{bin}/uh --version")
  end
end
