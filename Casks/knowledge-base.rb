cask "knowledge-base" do
  version "0.2.7"
  sha256 "53501ebf85fbae086955c23a11aa437a1260fbf485da3333cb66312a4d4f7f17"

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
