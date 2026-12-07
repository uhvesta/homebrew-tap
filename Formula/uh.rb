class Uh < Formula
  desc "Semantic code review tool with execution-order DAG and inline type-diff inlays"
  homepage "https://uh.uhvesta.com/"
  version "0.1.11"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/uh/releases/download/v0.1.11/uh-v0.1.11-darwin_arm64.tar.gz"
      sha256 "b8f2528fe0ee722d0649f16f7ee351cb09c5eb8eb4eaec8e1f7654be0b6f6f1f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/uh/releases/download/v0.1.11/uh-v0.1.11-linux_arm64.tar.gz"
      sha256 "ff8503f543436072bbd70a8760181c3a9c252aa2f3df238f3fd91e08491fb8a8"
    end

    on_intel do
      url "https://github.com/uhvesta/uh/releases/download/v0.1.11/uh-v0.1.11-linux_amd64.tar.gz"
      sha256 "8635608937ff7a7426f58f123d804d706ca9c9183f23897c467106f36cc7836e"
    end
  end

  def install
    bin.install "uh"
  end

  test do
    assert_match "uh ", shell_output("#{bin}/uh --version")
  end
end
