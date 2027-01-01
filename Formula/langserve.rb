class Langserve < Formula
  desc "Language servers, code search and debuggers for editors and language models"
  homepage "https://github.com/uhvesta/langserve"
  version "0.1.135"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/langserve/releases/download/v0.1.135/langserve-darwin_arm64.tar.gz"
      sha256 "15c7df5585a8fb87cf933988a4f3bcbc2f53e374b799716cad6611a61af1dcc6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/langserve/releases/download/v0.1.135/langserve-linux_arm64.tar.gz"
      sha256 "d78ccc77d9d753eb1a7afa0fcfdf374b6b0a1e9833b6ea3d85923af306d28920"
    end

    on_intel do
      url "https://github.com/uhvesta/langserve/releases/download/v0.1.135/langserve-linux_amd64.tar.gz"
      sha256 "da633db80cbd48531770a71997b7c0ba43ce39c5a9d6b02eb94b77e63070e468"
    end
  end

  def install
    bin.install "langserve"
  end

  test do
    assert_match "langserve", shell_output("#{bin}/langserve --version")
  end
end
