cask "praisonai" do
  arch arm: "apple-silicon", intel: "intel"

  version "4.13.0"
  sha256 arm:   "70ef446d88c91048e27f126dadb941c74421cce60a840ac225013a4e5912a761",
         intel: "eab11a5902c7a2294da20cbea23db31ee0967e6295382c28bf12269bb605784b"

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
