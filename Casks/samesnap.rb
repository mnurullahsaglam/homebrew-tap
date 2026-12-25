cask "samesnap" do
  version "0.7.1"
  sha256 "c0b47c55db27cb22f887edf91aac0de13d0dfe376f082336828a4cf1f10ad51d"

  url "https://github.com/mnurullahsaglam/Samesnap/releases/download/v#{version}/Samesnap-#{version}.zip"
  name "Samesnap"
  desc "Screenshot tool that remembers your selection per app and window size"
  homepage "https://github.com/mnurullahsaglam/Samesnap"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: ">= :sonoma"

  app "Samesnap.app"

  zap trash: [
    "~/Library/Application Scripts/com.mnurullahsaglam.samesnap",
    "~/Library/Containers/com.mnurullahsaglam.samesnap",
  ]
end
