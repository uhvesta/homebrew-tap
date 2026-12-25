class Pointer < Formula
  desc "Suggests your next edit in VS Code and Neovim, with the model you choose"
  homepage "https://github.com/uhvesta/pointer"
  version "0.1.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/pointer/releases/download/v0.1.0/pointer-0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "75af165c8b49d0360ca7d1ed4dc0649ee1362d33f8bfe131b5e7d7ab9a0af8e3"
    end

    on_intel do
      url "https://github.com/uhvesta/pointer/releases/download/v0.1.0/pointer-0.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "f90627a55529da1fd160948524ccf523f9531eb93d56fd7acb3b0ad43ac60332"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/pointer/releases/download/v0.1.0/pointer-0.1.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "2abc3c125b8d78def3949448b9c82c3dc5b7863e76ee10dba72ecd4f3e60be55"
    end

    on_intel do
      url "https://github.com/uhvesta/pointer/releases/download/v0.1.0/pointer-0.1.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7e58561f6932dc61d00c638393081ce35de0acbbae59166e30beaae8814b647f"
    end
  end

  def install
    bin.install "bin/pointerd", "bin/pointer-tune"
    pkgshare.install Dir["share/pointer/*"]
    prefix.install "LICENSES-OF-CRATES.txt"
  end

  def caveats
    <<~EOS
      To set pointer up in VS Code and Neovim, run:
        pointerd --install
      Run it again after an upgrade, so that the editors match.
      To use GitHub Copilot as the model, which needs Node.js, also run:
        pointerd --install copilot
    EOS
  end

  test do
    assert_match "pointerd #{version}", shell_output("#{bin}/pointerd --version")
    system bin/"pointerd", "--init"
    assert_path_exists testpath/".pointer.json"
    assert_path_exists pkgshare/"pointer.vsix"
  end
end
