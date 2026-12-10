class Rewind < Formula
  desc "Deterministic concurrency testing and time-travel replay for JVM and Python"
  homepage "https://github.com/uhvesta/rewind"
  version "0.1.9"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/rewind/releases/download/v0.1.9/rewind-v0.1.9-darwin_arm64.tar.gz"
      sha256 "0c632dac190887d712b948561a167558bfd9224509061e43a7af07385c954af1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/rewind/releases/download/v0.1.9/rewind-v0.1.9-linux_arm64.tar.gz"
      sha256 "697206737d961f7b4f14175cbce6b00d04cfb00177c638a416c7d999fc4a8b98"
    end

    on_intel do
      url "https://github.com/uhvesta/rewind/releases/download/v0.1.9/rewind-v0.1.9-linux_amd64.tar.gz"
      sha256 "8877261215dd17485b253cb9b37cd08d802fbc183c507aba177228b53388605a"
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
