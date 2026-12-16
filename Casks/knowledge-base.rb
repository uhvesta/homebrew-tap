cask "knowledge-base" do
  version "0.3.3"
  sha256 "54c1d95c24823c1df7ab4f8c82499fa4ecfe5a8fc4fcb5b1dd3bf609aab98256"

  url "https://github.com/uhvesta/knowledge-base/releases/download/v#{version}/Knowledge-Base-#{version}-macos.zip"
  name "Knowledge Base"
  desc "Desktop app for a structured markdown knowledge base"
  homepage "https://github.com/uhvesta/knowledge-base"

  app "Knowledge Base.app"

  # The app is signed ad hoc, not with a developer ID, so macOS would refuse
  # to open it from a download until the quarantine mark comes off.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/Knowledge Base.app"]
  end
end
