cask "office-species" do
  version "0.0.2"
  sha256 "1d1074cccc6082f724acdc083e7abf7bed5c4246da5318a0cb01160181855a72"

  url "https://github.com/ginstrom/office-species/releases/download/v#{version}/Office-Species-#{version}-mac-universal.dmg"
  name "Office Species"
  desc "Runs AI coding agents as an office of animals"
  homepage "https://github.com/ginstrom/office-species"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "Office Species.app"

  zap trash: "~/Library/Application Support/office-species"
end
