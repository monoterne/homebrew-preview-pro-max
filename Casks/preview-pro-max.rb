cask "preview-pro-max" do
  version "0.4.1"

  on_sequoia :or_older do
    sha256 "e5e1bd047afb9a033d49396b3436c8710151f51605588dd450ad1c639adfe551"
    url "https://github.com/monoterne/PreviewProMax/releases/download/v#{version}/PreviewProMax-mac-legacy.app.zip"
  end
  on_tahoe :or_newer do
    sha256 "94e9a33cec9234d82e7ec26afe579f004998d636061e4ec213138380deeef4e2"
    url "https://github.com/monoterne/PreviewProMax/releases/download/v#{version}/PreviewProMax-mac-adaptive.app.zip"
  end

  name "Preview Pro Max"
  desc "Desktop PDF viewer"
  homepage "https://github.com/monoterne/PreviewProMax"

  depends_on arch: :arm64
  depends_on macos: :big_sur

  app "Preview Pro Max.app"
end
