class Rewind < Formula
  desc "Deterministic concurrency testing and time-travel replay for JVM and Python"
  homepage "https://github.com/uhvesta/rewind"
  version "0.1.14"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/rewind/releases/download/v0.1.14/rewind-v0.1.14-darwin_arm64.tar.gz"
      sha256 "1e9674ac41ae7f8051b8b7de26385cf2460c995214c03e421912c8cd07a9ca15"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/rewind/releases/download/v0.1.14/rewind-v0.1.14-linux_arm64.tar.gz"
      sha256 "8e04337f703ddd49eb55358b56f63902b972b1c0dead78ae38b14c0dced62051"
    end

    on_intel do
      url "https://github.com/uhvesta/rewind/releases/download/v0.1.14/rewind-v0.1.14-linux_amd64.tar.gz"
      sha256 "83fa98f2652d0d17f954d5238b029828b25d7677c2695fcf53257b02afd85465"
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
