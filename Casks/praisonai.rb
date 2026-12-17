cask "praisonai" do
  arch arm: "apple-silicon", intel: "intel"

  version "4.9.4"
  sha256 arm:   "2e5661d64bec621820dbee1ead3964a8ded594d7a566f789a499c843fb08c95e",
         intel: "bc4a0df4ccf6479d0d9a970dcb3376ea9750876a115623990952d84c3f072e19"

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

  zap trash: [
    "~/Library/Application Support/PraisonAI",
    "~/Library/Application Support/ai.praison.desktop",
    "~/Library/Caches/ai.praison.desktop",
    "~/Library/Preferences/ai.praison.desktop.plist",
    "~/Library/Saved Application State/ai.praison.desktop.savedState",
    "~/Library/WebKit/ai.praison.desktop",
  ]
end
