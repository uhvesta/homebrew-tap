class Rewind < Formula
  desc "Deterministic concurrency testing and time-travel replay for JVM and Python"
  homepage "https://github.com/uhvesta/rewind"
  version "0.1.8"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/rewind/releases/download/v0.1.8/rewind-v0.1.8-darwin_arm64.tar.gz"
      sha256 "550640048eab35d2293493f71520106903ff1c8db6b95c6650122bc75b6e03c8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/rewind/releases/download/v0.1.8/rewind-v0.1.8-linux_arm64.tar.gz"
      sha256 "cb26776f80077d5d0fd012af452176de5136c9ee05ae31c2dc60fc1aed28113b"
    end

    on_intel do
      url "https://github.com/uhvesta/rewind/releases/download/v0.1.8/rewind-v0.1.8-linux_amd64.tar.gz"
      sha256 "ab52ae5607c4fe8d1d02cd57d84f3570973edae0ff4521b31d33c8527447b53a"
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
