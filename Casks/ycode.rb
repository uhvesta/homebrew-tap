cask "ycode" do
  version "0.1.118"
  sha256 "6f05c07ee10bcc31ca5fffd6602142f172c06ad2891a5bd9523b68c028676f0a"

  url "https://github.com/uhvesta/ycode/releases/download/v#{version}/ycode-#{version}-macos_arm64.zip"
  name "ycode"
  desc "Xcode-style editor for any language, with tree-sitter and language servers"
  homepage "https://github.com/uhvesta/ycode"

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "ycode.app"
  binary "#{appdir}/ycode.app/Contents/MacOS/ycode"
  binary "#{appdir}/ycode.app/Contents/Resources/bin/hold"

  # The app is signed ad hoc, not with a developer ID, so macOS would refuse to open it from a
  # download until the quarantine mark comes off.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/ycode.app"]
  end

  zap trash: "~/.config/ycode"

  caveats <<~EOS
    Open a project with:
      ycode path/to/project
    Terminals that outlive their window:
      hold help
    langserve is bundled for Go, Rust, Python, Java, Bazel/Starlark, Bash, Terraform,
    Helm, YAML, TOML, JSON and Markdown. Other languages (such as TypeScript, Swift, C
    and Blood) use servers on your PATH.
  EOS
end
