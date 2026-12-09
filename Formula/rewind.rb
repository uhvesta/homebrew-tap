class Rewind < Formula
  desc "Deterministic concurrency testing and time-travel replay for JVM and Python"
  homepage "https://github.com/uhvesta/rewind"
  version "0.1.4"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/rewind/releases/download/v0.1.4/rewind-v0.1.4-darwin_arm64.tar.gz"
      sha256 "421985391cf230e83e2aa33ea4b85e5823a95a8023ce079babdbabccbdf413e4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/rewind/releases/download/v0.1.4/rewind-v0.1.4-linux_arm64.tar.gz"
      sha256 "647f266df048beb531604dfd584bb0ed1a2618834328f85a50ab8d225d016e68"
    end

    on_intel do
      url "https://github.com/uhvesta/rewind/releases/download/v0.1.4/rewind-v0.1.4-linux_amd64.tar.gz"
      sha256 "e2cf529ba4f20e38a9f7252a4f5245327c7a6d780b9df7404e629514fea45cd6"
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
