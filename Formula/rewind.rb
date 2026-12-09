class Rewind < Formula
  desc "Deterministic concurrency testing and time-travel replay for JVM and Python"
  homepage "https://github.com/uhvesta/rewind"
  version "0.1.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/rewind/releases/download/v0.1.1/rewind-v0.1.1-darwin_arm64.tar.gz"
      sha256 "1e8f064ca4b92914445367f3025491d821053624229ee8911aac7ef32522cf84"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/rewind/releases/download/v0.1.1/rewind-v0.1.1-linux_arm64.tar.gz"
      sha256 "d3e6a6b7cf104d56c9724875c0f02711fb7cde090c54837a6b284941ac7e4e36"
    end

    on_intel do
      url "https://github.com/uhvesta/rewind/releases/download/v0.1.1/rewind-v0.1.1-linux_amd64.tar.gz"
      sha256 "ca398d2a02c767ced847a1164a270b0088570e9f0e4190eb216678a0cfbdef53"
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
