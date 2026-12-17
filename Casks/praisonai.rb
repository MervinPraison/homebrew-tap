cask "praisonai" do
  arch arm: "apple-silicon", intel: "intel"

  version "4.9.6"
  sha256 arm:   "1ae86dcfbc2032c401ca94236d4f659c3897dcea0405fbc3e90cbab8c9b31c66",
         intel: "0b484c3670db39feeb4d375f7be595d95f48494624c08799ea723ec75cee706f"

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
