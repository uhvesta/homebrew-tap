class Rewind < Formula
  desc "Deterministic concurrency testing and time-travel replay for JVM and Python"
  homepage "https://github.com/uhvesta/rewind"
  version "0.1.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/rewind/releases/download/v0.1.0/rewind-v0.1.0-darwin_arm64.tar.gz"
      sha256 "f7a98cc6e4d1c0dcc53fd4ffe431d089ca06a360f7df6e17dd3ce3967d08013d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/rewind/releases/download/v0.1.0/rewind-v0.1.0-linux_arm64.tar.gz"
      sha256 "457c8d3429cac0c6b8904693d06620cce14b1e5d85d7e84f17de5a6f66117970"
    end

    on_intel do
      url "https://github.com/uhvesta/rewind/releases/download/v0.1.0/rewind-v0.1.0-linux_amd64.tar.gz"
      sha256 "e46fedc83f9a169690fd564cfc19aa8c5358641d07ce21044851f736780b08f4"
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
