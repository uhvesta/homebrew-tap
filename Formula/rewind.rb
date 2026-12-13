class Rewind < Formula
  desc "Deterministic concurrency testing and time-travel replay for JVM and Python"
  homepage "https://github.com/uhvesta/rewind"
  version "0.1.16"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/rewind/releases/download/v0.1.16/rewind-v0.1.16-darwin_arm64.tar.gz"
      sha256 "c96c8790835af9c447522d8812687dfbfb64e5a8de7e950bfffc5753178cee68"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/rewind/releases/download/v0.1.16/rewind-v0.1.16-linux_arm64.tar.gz"
      sha256 "16be1a914ebdcb51c63bc0e58fb040045412dd676d0a5aea2cbd46f94fa640c2"
    end

    on_intel do
      url "https://github.com/uhvesta/rewind/releases/download/v0.1.16/rewind-v0.1.16-linux_amd64.tar.gz"
      sha256 "8b125d93b4d2c94470c845bb019c6093d38f0606f72064d8eb0522659828b1c2"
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
