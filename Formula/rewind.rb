class Rewind < Formula
  desc "Deterministic concurrency testing and time-travel replay for JVM and Python"
  homepage "https://github.com/uhvesta/rewind"
  version "0.1.13"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/rewind/releases/download/v0.1.13/rewind-v0.1.13-darwin_arm64.tar.gz"
      sha256 "b1f23ab95c0eb193228d4bd07e2ae2412c34ff3c286ede0d97af08971a0a5460"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/rewind/releases/download/v0.1.13/rewind-v0.1.13-linux_arm64.tar.gz"
      sha256 "1be6479ee67bf3a43e08d127c957a2dd408d6e3de656ff897370ff456469ad6d"
    end

    on_intel do
      url "https://github.com/uhvesta/rewind/releases/download/v0.1.13/rewind-v0.1.13-linux_amd64.tar.gz"
      sha256 "deb4f3a56d9ac2756e6e549753959c6b15bf98d7be2f425c3c8196f1bacf64e9"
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
