cask "link-stripper" do
  version "1.2"
  sha256 "646a2637273363cace616871ab580e18b650ad203739a75770df92d2d82c98e2"

  url "https://github.com/silkyapps/link-stripper/releases/download/v#{version}/LinkStripper-#{version}.zip"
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
