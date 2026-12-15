cask "preview-pro-max" do
  version "0.4.4"

  on_sequoia :or_older do
    sha256 "83948e4f0db614bf68730beb55d3561a01df2ae4f2a8c7f3d91ba02e591738c9"
    url "https://github.com/monoterne/PreviewProMax/releases/download/v#{version}/PreviewProMax-mac-legacy.app.zip"
  end
  on_tahoe :or_newer do
    sha256 "3ce13519da57a71bf4ab111d210638b5e01b0f33b6dee7a2d07024322598ada1"
    url "https://github.com/monoterne/PreviewProMax/releases/download/v#{version}/PreviewProMax-mac-adaptive.app.zip"
  end

  name "Preview Pro Max"
  desc "Desktop PDF viewer"
  homepage "https://github.com/monoterne/PreviewProMax"

  depends_on arch: :arm64
  depends_on macos: :big_sur

  app "Preview Pro Max.app"
end
