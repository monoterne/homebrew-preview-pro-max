cask "preview-pro-max" do
  version "0.5.1"

  on_sequoia :or_older do
    sha256 "1aca4198aaffd4b2f2e1045d7a5081c533710b19f94b98b53b36424484086490"
    url "https://github.com/monoterne/PreviewProMax/releases/download/v#{version}/PreviewProMax-mac-legacy.app.zip"
  end
  on_tahoe :or_newer do
    sha256 "b3ed37251263570f3a2144b72314314fabbb31a128171067c2bda77fa1525290"
    url "https://github.com/monoterne/PreviewProMax/releases/download/v#{version}/PreviewProMax-mac-adaptive.app.zip"
  end

  name "Preview Pro Max"
  desc "Desktop PDF viewer"
  homepage "https://github.com/monoterne/PreviewProMax"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Preview Pro Max.app"
end
