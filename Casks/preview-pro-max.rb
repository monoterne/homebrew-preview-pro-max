cask "preview-pro-max" do
  version "0.5.0"

  on_sequoia :or_older do
    sha256 "1e6b478d253418dd2138ef41af578492abed0de0dbbbe5d1cd59f052be2dcbe2"
    url "https://github.com/monoterne/PreviewProMax/releases/download/v#{version}/PreviewProMax-mac-legacy.app.zip"
  end
  on_tahoe :or_newer do
    sha256 "9c9a40ed8fc7b0e25a2474b030b360a2d1046732286f2836b0ce04f799efe6f5"
    url "https://github.com/monoterne/PreviewProMax/releases/download/v#{version}/PreviewProMax-mac-adaptive.app.zip"
  end

  name "Preview Pro Max"
  desc "Desktop PDF viewer"
  homepage "https://github.com/monoterne/PreviewProMax"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Preview Pro Max.app"
end
