class Rewind < Formula
  desc "Deterministic concurrency testing and time-travel replay for JVM and Python"
  homepage "https://github.com/uhvesta/rewind"
  version "0.1.6"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/rewind/releases/download/v0.1.6/rewind-v0.1.6-darwin_arm64.tar.gz"
      sha256 "a95aa81d57d2eec1b271f52d41c0410b52ae47349bb2ed334e8b5a6fc8b2e623"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/rewind/releases/download/v0.1.6/rewind-v0.1.6-linux_arm64.tar.gz"
      sha256 "eabb941e07a60269e4978f74949d3fdad31df974c73630bc60de807547c513a0"
    end

    on_intel do
      url "https://github.com/uhvesta/rewind/releases/download/v0.1.6/rewind-v0.1.6-linux_amd64.tar.gz"
      sha256 "887c129d527ec4b2ddf4d690e600f727bf7d5b48fb5f1dea63d3d7795a57bfce"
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
