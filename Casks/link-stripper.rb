cask "link-stripper" do
  version "1.0"
  sha256 "4ffe5521f76bf99e4c5d35064ed016807582f9871d04283dd4ccea8efd918c63"

  url "https://github.com/wallace/stripper/releases/download/v#{version}/LinkStripper-#{version}.zip",
      verified: "github.com/wallace/stripper/"
  name "Link Stripper"
  desc "Menu bar app that removes tracking parameters from copied links"
  homepage "https://silkyapps.com/link-stripper/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "Link Stripper.app"

  uninstall quit: "com.silkyapps.linkstripper"

  zap trash: "~/Library/Containers/com.silkyapps.linkstripper"
end
