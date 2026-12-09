class Rewind < Formula
  desc "Deterministic concurrency testing and time-travel replay for JVM and Python"
  homepage "https://github.com/uhvesta/rewind"
  version "0.1.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/rewind/releases/download/v0.1.2/rewind-v0.1.2-darwin_arm64.tar.gz"
      sha256 "452d0824feede8b6156412aa78a1438138b397ec816ad1448cc559d1229e9a9f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/rewind/releases/download/v0.1.2/rewind-v0.1.2-linux_arm64.tar.gz"
      sha256 "cb2e42dbe171f312896fd0ad93b6201d37bacc60a5fc1bbda4a6a0879d223162"
    end

    on_intel do
      url "https://github.com/uhvesta/rewind/releases/download/v0.1.2/rewind-v0.1.2-linux_amd64.tar.gz"
      sha256 "a9cd65c854b6a5de36537a92acdae84baa200e6607f798c11e05a2f5edaf32cb"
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
