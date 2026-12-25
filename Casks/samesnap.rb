cask "samesnap" do
  version "0.7.2"
  sha256 "3e6b9ed259377eb15873492cde3588f9064d984be1be91d8c8bf9f2b3d58ab5b"

  url "https://github.com/mnurullahsaglam/samesnap/releases/download/v#{version}/Samesnap-#{version}.zip"
  name "Samesnap"
  desc "Screenshot tool that remembers your selection per app and window size"
  homepage "https://github.com/mnurullahsaglam/samesnap"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Samesnap.app"

  zap trash: [
    "~/Library/Application Scripts/com.mnurullahsaglam.samesnap",
    "~/Library/Containers/com.mnurullahsaglam.samesnap",
  ]
end
