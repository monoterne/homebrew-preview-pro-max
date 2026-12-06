cask "preview-pro-max" do
  version "0.4.2"

  on_sequoia :or_older do
    sha256 "100c8aeeb01d32184a05655e1a8ba4d17388fa3061df2061845e9e5c8ed074fe"
    url "https://github.com/monoterne/PreviewProMax/releases/download/v#{version}/PreviewProMax-mac-legacy.app.zip"
  end
  on_tahoe :or_newer do
    sha256 "770ad9ab0f3b8402588852d2ac8226198e03132305ac808f48602e6e52b3fb8b"
    url "https://github.com/monoterne/PreviewProMax/releases/download/v#{version}/PreviewProMax-mac-adaptive.app.zip"
  end

  name "Preview Pro Max"
  desc "Desktop PDF viewer"
  homepage "https://github.com/monoterne/PreviewProMax"

  depends_on arch: :arm64
  depends_on macos: :big_sur

  app "Preview Pro Max.app"
end
