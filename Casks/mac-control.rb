cask "mac-control" do
  version "1.32.0"
  sha256 "c4f5e710bcdd73e4799717989b39927b66f232ba16c270ef3871e417cd51462d"

  url "https://github.com/LaButteRonde/homebrew-mac-control/releases/download/v#{version}/MacControl-darwin-arm64-#{version}.zip"
  name "Mac Control"
  desc "Menu bar host for plugins that speak JSON-RPC"
  homepage "https://github.com/LaButteRonde/homebrew-mac-control"

  depends_on macos: :sonoma
  depends_on arch: :arm64

  app "Mac Control.app"

  # Mise à jour : Homebrew quitte proprement l'app en cours, qui arrête ses plugins (TERM en filet), puis la rouvre
  # lui-même.
  uninstall quit:   "fr.yayadev.mac-control",
            signal: ["TERM", "fr.yayadev.mac-control"]

  zap trash: [
    "~/Library/Application Support/mac-control",
    "~/Library/Preferences/fr.yayadev.mac-control.plist",
  ]

  caveats <<~EOS
    Mise à jour depuis une version d'avant la 1.32.0, à faire devant le Mac : macOS peut demander de confirmer
    l'ouverture, puis redemande une fois les autorisations dont les plugins ont besoin.

    Pour démarrer Mac Control après une première installation :
      open "#{appdir}/Mac Control.app"
  EOS
end
