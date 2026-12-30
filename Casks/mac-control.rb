cask "mac-control" do
  version "1.33.0"
  sha256 "6c79b8af09d46c21410d0ad3e03595c0dd068e8afdc49cc351e000ca605fbff1"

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

  # Homebrew garde le dossier de l'ancienne version, et macOS y a retenu l'ancien signataire : il refuserait
  # d'ouvrir l'app, signée autrement depuis. On la recopie dans un dossier neuf, sans toucher à sa quarantaine :
  # macOS la contrôle toujours (MACC-112, essayé le 28/12/2026).
  postflight_steps do
    run "/bin/sh", args: [
      "-c",
      'cp -pR "$1" "$2/neuf" && mv "$1" "$2/ancien" && { mv "$2/neuf" "$1" || mv "$2/ancien" "$1"; }; ' \
      'for d in neuf ancien; do [ ! -e "$2/$d" ] || rm -r "$2/$d"; done',
      "dossier-neuf", "{{appdir}}/Mac Control.app", "{{staged_path}}"
    ], must_succeed: false
  end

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
