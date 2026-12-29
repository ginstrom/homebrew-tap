cask "office-species" do
  version "0.1.0"
  sha256 "accb34b9bc9eb7f3090488006a8cbb62bdf2b3133230105fd67810e69104d427"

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
