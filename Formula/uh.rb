class Uh < Formula
  desc "Execution-order code review and static call/dataflow graph CLI"
  homepage "https://uh.uhvesta.com/"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/uh/releases/download/v0.1.0/uh-v0.1.0-darwin_arm64.tar.gz"
      sha256 "0349d97b69de8460022520521af45b20f9a956018c81cdd306e1652a9c596deb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/uh/releases/download/v0.1.0/uh-v0.1.0-linux_arm64.tar.gz"
      sha256 "c62bf20ac6450d1e76733e5906f0a01c67cca72fd1ec4979db66da573aec92a5"
    end

    on_intel do
      url "https://github.com/uhvesta/uh/releases/download/v0.1.0/uh-v0.1.0-linux_amd64.tar.gz"
      sha256 "187cd2d189406d8c49dbba7aecb6eb3e793c0ad1cc192bf6cc2e04c32587ca4e"
    end
  end

  def install
    bin.install "uh"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/uh --version")
  end
end
