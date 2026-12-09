class Rewind < Formula
  desc "Deterministic concurrency testing and time-travel replay for JVM and Python"
  homepage "https://github.com/uhvesta/rewind"
  version "0.1.7"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/rewind/releases/download/v0.1.7/rewind-v0.1.7-darwin_arm64.tar.gz"
      sha256 "159efe883d11c3140ab6ad2989fc9fca0e265a4e7eb6191cbe3b94f3b630727a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/rewind/releases/download/v0.1.7/rewind-v0.1.7-linux_arm64.tar.gz"
      sha256 "27455310d8189e4142e8f86a14f113a468afba772ccb4a5f1538cc51c1f15ee1"
    end

    on_intel do
      url "https://github.com/uhvesta/rewind/releases/download/v0.1.7/rewind-v0.1.7-linux_amd64.tar.gz"
      sha256 "9c21878d20661b7e38bc25753059538b6a85379b76151d655e839983a63acd6e"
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
