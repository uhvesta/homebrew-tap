class Uh < Formula
  desc "Semantic code review tool with execution-order DAG and inline type-diff inlays"
  homepage "https://uh.uhvesta.com/"
  version "0.1.13"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/uh/releases/download/v0.1.13/uh-v0.1.13-darwin_arm64.tar.gz"
      sha256 "e742cc2b936ae554588b57b0d793fdf739f013b41d68e1d0e9819649a7c733ff"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/uh/releases/download/v0.1.13/uh-v0.1.13-linux_arm64.tar.gz"
      sha256 "a53842a95c15768fb7366f13d6084e5c737a760638faec1675971ee775329a1c"
    end

    on_intel do
      url "https://github.com/uhvesta/uh/releases/download/v0.1.13/uh-v0.1.13-linux_amd64.tar.gz"
      sha256 "16fadc4578ed6e66e3b8a89f8ae4323ca970405dd3e9a1a29a0fdde8860ca1cc"
    end
  end

  def install
    bin.install "uh"
  end

  test do
    assert_match "uh ", shell_output("#{bin}/uh --version")
  end
end
