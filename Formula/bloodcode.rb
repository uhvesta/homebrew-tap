class Bloodcode < Formula
  desc "Lean coding agent for the terminal, written in Blood"
  homepage "https://github.com/uhvesta/bloodcode"
  version "0.1.55"
  license "MIT"

  on_macos do
    depends_on macos: :sequoia

    on_arm do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.55/bloodcode-0.1.55-macos_arm64.tar.gz"
      sha256 "05371677727835b2165e2884fbc49b664bb23048c7dd38018cd7b6340500bf52"
    end

    on_intel do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.55/bloodcode-0.1.55-macos_x86_64.tar.gz"
      sha256 "0a598b69369f09d2c3d9a29adb14a968b1faf3a9bfb4e27df73283eec6c8de79"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.55/bloodcode-0.1.55-linux_arm64.tar.gz"
      sha256 "46e9e1bbe2059b0e4734d8e89080251a105f9026274efe63373474c5e70cdac5"
    end

    on_intel do
      url "https://github.com/uhvesta/bloodcode/releases/download/v0.1.55/bloodcode-0.1.55-linux_x86_64.tar.gz"
      sha256 "4575852df7f11fb36efe05d8be9152b94d48617cd202f87628dce3a559c0bc38"
    end
  end

  def install
    bin.install "bloodcode"
    prefix.install "LICENSE-APACHE.txt", "LICENSES-OF-BLOOD.txt", "THIRD-PARTY-NOTICES.md"
    generate_completions_from_executable(bin/"bloodcode", "completions")
  end

  def caveats
    <<~EOS
      It keeps what it has in ~/.bloodcode. If you have the Rust app it was ported from, cheaphand,
      the first start takes over its settings and its Copilot runtime, and changes nothing there.
      Otherwise it offers to fetch the runtime (about 250 MB).
      After an upgrade, run:
        bloodcode setup
    EOS
  end

  test do
    assert_match "bloodcode #{version}", shell_output("#{bin}/bloodcode --version")
  end
end
