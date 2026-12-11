class Rewind < Formula
  desc "Deterministic concurrency testing and time-travel replay for JVM and Python"
  homepage "https://github.com/uhvesta/rewind"
  version "0.1.12"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/rewind/releases/download/v0.1.12/rewind-v0.1.12-darwin_arm64.tar.gz"
      sha256 "94bd7da86222fa3aa17408021307f345defa24df042961c8caaa64f5137ad892"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/rewind/releases/download/v0.1.12/rewind-v0.1.12-linux_arm64.tar.gz"
      sha256 "f3183e75af124f4c41476fa19d664d91c5503f45546898c6057efd1820cf1001"
    end

    on_intel do
      url "https://github.com/uhvesta/rewind/releases/download/v0.1.12/rewind-v0.1.12-linux_amd64.tar.gz"
      sha256 "e2c54b4aeec4f2a470b97b8667fbae7338219a6641336d8a774c9db8e7ac3338"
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
