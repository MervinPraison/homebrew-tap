cask "praisonai" do
  arch arm: "apple-silicon", intel: "intel"

  version "4.9.11"
  sha256 arm:   "7319590ebd15c659669f14dd1c58b3ef4dd103d83be7a39e85441991e9ecb174",
         intel: "0152bff064f401fa6a0a5eca31354ebe8bedefa30f1044c097904b9b64d0b88c"

  url "https://github.com/MervinPraison/PraisonAI/releases/download/v#{version}/PraisonAI-v#{version}-macos-#{arch}.dmg"
  name "PraisonAI"
  desc "Multi-agent AI desktop app with local-first Computer Use and voice control"
  homepage "https://github.com/MervinPraison/PraisonAI"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :ventura

  app "PraisonAI.app"
  binary "#{appdir}/PraisonAI.app/Contents/MacOS/praisonai-desktop"

  zap trash: [
    "~/Library/Application Support/PraisonAI",
    "~/Library/Application Support/ai.praison.desktop",
    "~/Library/Caches/ai.praison.desktop",
    "~/Library/Preferences/ai.praison.desktop.plist",
    "~/Library/Saved Application State/ai.praison.desktop.savedState",
    "~/Library/WebKit/ai.praison.desktop",
  ]
end
