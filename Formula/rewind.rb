class Rewind < Formula
  desc "Deterministic concurrency testing and time-travel replay for JVM and Python"
  homepage "https://github.com/uhvesta/rewind"
  version "0.1.3"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/rewind/releases/download/v0.1.3/rewind-v0.1.3-darwin_arm64.tar.gz"
      sha256 "d2b933382a2dde71df97118d5c45a3f33e2b1753faaa5447629f69b5ad84c1ff"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/rewind/releases/download/v0.1.3/rewind-v0.1.3-linux_arm64.tar.gz"
      sha256 "e2c5a0a7bcbc31c062597319b8c4c9065fb2ddfcb82dead600cced1749a90ef7"
    end

    on_intel do
      url "https://github.com/uhvesta/rewind/releases/download/v0.1.3/rewind-v0.1.3-linux_amd64.tar.gz"
      sha256 "a619d2c0fa4a52a841d8631a35a0ba8da97b2c4a1067f82d9a3a53fb0d7f607f"
    end
  end

  def install
    bin.install Dir["bin/*"]
    libexec.install "lib", "gradle"
  end

  def caveats
    <<~EOS
      Gradle init scripts and plugin JARs are installed under:
        #{libexec}/gradle/rewind-init.gradle.kts
        #{libexec}/gradle/rewind-diagnose-init.gradle.kts
        #{libexec}/lib/
    EOS
  end

  test do
    assert_match "Usage: rewind", shell_output("#{bin}/rewind --help")
    assert_match "rewind ", shell_output("#{bin}/rewind --version")
    assert_match "Usage: rewindjvm", shell_output("#{bin}/rewindjvm --help")
    assert_match "Usage: rewindpy", shell_output("#{bin}/rewindpy --help")
    assert_match "rewindjvm ", shell_output("#{bin}/rewindjvm --version")
  end
end
