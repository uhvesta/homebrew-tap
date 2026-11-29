class Uh < Formula
  desc "Semantic code review tool with execution-order DAG and inline type-diff inlays"
  homepage "https://uh.uhvesta.com/"
  version "0.1.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/uh/releases/download/v0.1.4/uh-v0.1.4-darwin_arm64.tar.gz"
      sha256 "1fa2a212f2269e2b4e7bc11c780c69950375c92cb6a396f972cce38ef80cb9af"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/uh/releases/download/v0.1.4/uh-v0.1.4-linux_arm64.tar.gz"
      sha256 "70cd96d4c7c61b31b252c0373b3c0a83ddae93cf07c1417b100611064f02cf2a"
    end

    on_intel do
      url "https://github.com/uhvesta/uh/releases/download/v0.1.4/uh-v0.1.4-linux_amd64.tar.gz"
      sha256 "02d8307e641acac3ab702c7ffafd62eb2253c33f398d86c8f93c0a8acd181dad"
    end
  end

  def install
    bin.install "uh"
  end

  test do
    assert_match "uh ", shell_output("#{bin}/uh --version")
  end
end
