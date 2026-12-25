class Uh < Formula
  desc "Semantic code review tool with execution-order DAG and inline type-diff inlays"
  homepage "https://uh.uhvesta.com/"
  version "0.1.14"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/uh/releases/download/v0.1.14/uh-v0.1.14-darwin_arm64.tar.gz"
      sha256 "cd6173f202c186c8884073471d3aff5eb14a94413848ca1d41894a1c8d98ff9e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/uh/releases/download/v0.1.14/uh-v0.1.14-linux_arm64.tar.gz"
      sha256 "56d6d27e5436957af8d4b5103d5ccfc04c3613ebf6216ef3d7edb507ca79b450"
    end

    on_intel do
      url "https://github.com/uhvesta/uh/releases/download/v0.1.14/uh-v0.1.14-linux_amd64.tar.gz"
      sha256 "8b9c90300567f656cadb558137cbedc1f5b9d8ea06ffc04dcc9028bccc00fae2"
    end
  end

  def install
    bin.install "uh"
  end

  test do
    assert_match "uh ", shell_output("#{bin}/uh --version")
  end
end
