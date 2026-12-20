cask "link-stripper" do
  version "1.1"
  sha256 "899db9bf55ce566bc78509694bad696ed259f6e0bda08c455a745a9187d5667e"

  url "https://github.com/silkyapps/link-stripper/releases/download/v#{version}/LinkStripper-#{version}.zip",
      verified: "github.com/silkyapps/link-stripper/"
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
