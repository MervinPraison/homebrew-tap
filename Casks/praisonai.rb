cask "praisonai" do
  arch arm: "apple-silicon", intel: "intel"

  version "4.9.7"
  sha256 arm:   "c74f771c5fa7b1f857d657a61676687e8ac84368b69fca0f859f1a9985ae6986",
         intel: "7b9b0d551ddb09bd8f55c4e2e4c853e30c9aef577bc1fdeda408c87e65d420d7"

  url "https://github.com/MervinPraison/PraisonAI/releases/download/v#{version}/PraisonAI-v#{version}-macos-#{arch}.dmg"
  name "PraisonAI"
  desc "Multi-agent AI desktop app with local-first Computer Use and voice control"
  homepage "https://github.com/MervinPraison/PraisonAI"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: ">= :ventura"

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
