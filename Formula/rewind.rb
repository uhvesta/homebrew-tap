class Rewind < Formula
  desc "Deterministic concurrency testing and time-travel replay for JVM and Python"
  homepage "https://github.com/uhvesta/rewind"
  version "0.1.15"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/rewind/releases/download/v0.1.15/rewind-v0.1.15-darwin_arm64.tar.gz"
      sha256 "a3af4b06d54b74b5cede02a955cb47b029b68f0ada416085a7694e2d2a74b01e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/rewind/releases/download/v0.1.15/rewind-v0.1.15-linux_arm64.tar.gz"
      sha256 "a510270bdac76d804ac84383b3406551c9bb32d0df6c674d0df6763f5fb4c416"
    end

    on_intel do
      url "https://github.com/uhvesta/rewind/releases/download/v0.1.15/rewind-v0.1.15-linux_amd64.tar.gz"
      sha256 "b44cb39914de247f5c5499e9d397ef7c5308d5a9e4b498c3ead6ab4f19c96519"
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
