cask "office-species" do
  version "0.0.1"
  sha256 "019aab662b116e8c0ddc09309858ae608caa59abc8317adef4104e4d91762461"

  url "https://github.com/ginstrom/office-species/releases/download/v#{version}/Office-Species-#{version}-mac-universal.dmg"
  name "Office Species"
  desc "Runs AI coding agents as an office of animals"
  homepage "https://github.com/ginstrom/office-species"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :catalina

  app "Office Species.app"

  zap trash: "~/Library/Application Support/office-species"
end
