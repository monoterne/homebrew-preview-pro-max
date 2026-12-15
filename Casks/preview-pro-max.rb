cask "preview-pro-max" do
  version "0.4.3"

  on_sequoia :or_older do
    sha256 "717f8dc4c132766b48ef7641bc9ec0c3419928552d934edc6a3d08ebedf17b7c"
    url "https://github.com/monoterne/PreviewProMax/releases/download/v#{version}/PreviewProMax-mac-legacy.app.zip"
  end
  on_tahoe :or_newer do
    sha256 "1604a13cdb6761003209cd3198b2ac03589f6e3d5436daad80b5b97911d5d35f"
    url "https://github.com/monoterne/PreviewProMax/releases/download/v#{version}/PreviewProMax-mac-adaptive.app.zip"
  end

  name "Preview Pro Max"
  desc "Desktop PDF viewer"
  homepage "https://github.com/monoterne/PreviewProMax"

  depends_on arch: :arm64
  depends_on macos: :big_sur

  app "Preview Pro Max.app"
end
