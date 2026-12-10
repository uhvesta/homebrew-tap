class Rewind < Formula
  desc "Deterministic concurrency testing and time-travel replay for JVM and Python"
  homepage "https://github.com/uhvesta/rewind"
  version "0.1.10"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/uhvesta/rewind/releases/download/v0.1.10/rewind-v0.1.10-darwin_arm64.tar.gz"
      sha256 "18405eec2ecd6cc9f324592e5cd67ef5e93089489df58fa28b247d2545de5002"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/rewind/releases/download/v0.1.10/rewind-v0.1.10-linux_arm64.tar.gz"
      sha256 "5a026da902384bba8fb840c467b4a0a26807f596874428677781861a4ee12802"
    end

    on_intel do
      url "https://github.com/uhvesta/rewind/releases/download/v0.1.10/rewind-v0.1.10-linux_amd64.tar.gz"
      sha256 "b9bbd08fa28624c8010b133fa6ddbabd489e794d92b98191110387771a2b886e"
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
