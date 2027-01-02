cask "praisonai" do
  arch arm: "apple-silicon", intel: "intel"

  version "4.15.0"
  sha256 arm:   "3391eb504d7f3552539b903fccad4019b54a6b40901cf7bf6062dcd930bc372a",
         intel: "7069ad4f8e7633b4684c215b24b8887d793b16888e51d5c3b14a7681c14cc033"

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
