cask "office-species" do
  version "0.1.1"
  sha256 "829d62e95afdd0b63edb86569212af3edf14f4d79be3b8752c1645cb5da544f4"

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
