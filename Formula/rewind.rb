class Rewind < Formula
  desc "Deterministic concurrency testing and time-travel replay for JVM and Python"
  homepage "https://github.com/uhvesta/rewind"
  version "0.1.5"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/rewind/releases/download/v0.1.5/rewind-v0.1.5-darwin_arm64.tar.gz"
      sha256 "fc9bb0df9f7278942fc2243425b38b4de95df12f077c23c0bc2539fce0e373f5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/rewind/releases/download/v0.1.5/rewind-v0.1.5-linux_arm64.tar.gz"
      sha256 "a4db920b4a38b4be735932a74d731b5d2c348ee085f0ed044d0a5d5fac777418"
    end

    on_intel do
      url "https://github.com/uhvesta/rewind/releases/download/v0.1.5/rewind-v0.1.5-linux_amd64.tar.gz"
      sha256 "94843fd273c390eceaee788ad1513cc15051e204a8caf5ad6eaa458bbbebd353"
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
