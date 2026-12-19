cask "fallow-writer" do
  version "1.1.0"
  sha256 "b8b35435c09f925e1cccd445c46e131d9923194aaa66159105b92dbf33f7fbb8"

  url "https://github.com/ryanromanov/fallow-writer/releases/download/v#{version}/Fallow-#{version}.zip"
  name "Fallow"
  desc "Distraction-free writing app with ambient sound"
  homepage "https://github.com/ryanromanov/fallow-writer"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "Fallow.app"

  # Fallow is sandboxed, so everything it keeps (settings, unsaved drafts) is in its container.
  zap trash: [
    "~/Library/Application Scripts/com.ryanromanov.Fallow",
    "~/Library/Containers/com.ryanromanov.Fallow",
  ]
end
