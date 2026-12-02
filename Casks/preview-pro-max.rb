cask "preview-pro-max" do
  version "0.4.0"

  on_sequoia :or_older do
    sha256 "4d8cddf7ff20c0b0b6dd075be141f9a87a2e26ce9bfc7c12e6cd2d0238ee2373"
    url "https://github.com/monoterne/PreviewProMax/releases/download/v#{version}/PreviewProMax-mac-legacy.app.zip"
  end
  on_tahoe :or_newer do
    sha256 "4902bb3d968a3f1fb8e520e7f37718e26440ffe398ad8e522ed2cb672dfca0f8"
    url "https://github.com/monoterne/PreviewProMax/releases/download/v#{version}/PreviewProMax-mac-adaptive.app.zip"
  end

  name "Preview Pro Max"
  desc "Desktop PDF viewer"
  homepage "https://github.com/monoterne/PreviewProMax"

  depends_on arch: :arm64
  depends_on macos: :big_sur

  app "Preview Pro Max.app"
end
