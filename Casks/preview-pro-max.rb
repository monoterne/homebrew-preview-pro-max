cask "preview-pro-max" do
  version "0.5.2"

  on_sequoia :or_older do
    sha256 "0eaa55ba31184a56746059f97695d2f52433198e6fa6ac0bec20146f56b3dfc1"
    url "https://github.com/monoterne/PreviewProMax/releases/download/v#{version}/PreviewProMax-mac-legacy.app.zip"
  end
  on_tahoe :or_newer do
    sha256 "1e861a07034fa147dc6b21454cda99bc8917c46eb655620be069757f863de227"
    url "https://github.com/monoterne/PreviewProMax/releases/download/v#{version}/PreviewProMax-mac-adaptive.app.zip"
  end

  name "Preview Pro Max"
  desc "Desktop PDF viewer"
  homepage "https://github.com/monoterne/PreviewProMax"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Preview Pro Max.app"
end
