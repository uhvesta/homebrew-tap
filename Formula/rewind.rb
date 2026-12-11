class Rewind < Formula
  desc "Deterministic concurrency testing and time-travel replay for JVM and Python"
  homepage "https://github.com/uhvesta/rewind"
  version "0.1.11"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/rewind/releases/download/v0.1.11/rewind-v0.1.11-darwin_arm64.tar.gz"
      sha256 "c6ec3c2686cb8bb90ba634a50af2ad39fb053c26658e3b74bdec989a023b5435"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/rewind/releases/download/v0.1.11/rewind-v0.1.11-linux_arm64.tar.gz"
      sha256 "219054738c1fe7737fd01727826e78fdcd05204b2a89145585fd65e6f4d9a294"
    end

    on_intel do
      url "https://github.com/uhvesta/rewind/releases/download/v0.1.11/rewind-v0.1.11-linux_amd64.tar.gz"
      sha256 "b29ca5bad497ef073fd7a4176f5d38b22f83bfc3e540d589eb355ed7a564e342"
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
