class Uh < Formula
  desc "Semantic code review tool with execution-order DAG and inline type-diff inlays"
  homepage "https://uh.uhvesta.com/"
  version "0.1.7"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/uh/releases/download/v0.1.7/uh-v0.1.7-darwin_arm64.tar.gz"
      sha256 "339a60a93788d58e924d2e0b1a89dea4d773117d626bb0c639e45c90a61370f0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/uh/releases/download/v0.1.7/uh-v0.1.7-linux_arm64.tar.gz"
      sha256 "87d89edf58106210636bd6c9966c226ce318dd88681371b2a05453c6a17de49f"
    end

    on_intel do
      url "https://github.com/uhvesta/uh/releases/download/v0.1.7/uh-v0.1.7-linux_amd64.tar.gz"
      sha256 "9515194bf090beb11386849b72ecc7946499ae763bfede5effb4bad08411d372"
    end
  end

  def install
    bin.install "uh"
  end

  test do
    assert_match "uh ", shell_output("#{bin}/uh --version")
  end
end
