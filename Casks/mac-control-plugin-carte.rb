cask "mac-control-plugin-carte" do
  version "1.9.0"
  sha256 "252c20ec73d990a9538612ff79d967015a1a12ef3375af04aafe78b8dde50136"

  url "https://github.com/LaButteRonde/mac-control-plugin-carte/releases/download/carte-#{version}/carte-#{version}.zip"
  name "Carte"
  desc "La carte de décisions dans le navigateur : l'app démarre avec le plugin, montre les cartes d'un dossier, et c'est ton agent qui les écrit."
  homepage "https://github.com/LaButteRonde/mac-control-plugin-carte"

  depends_on formula: "node"

  artifact "carte.mcplugin",
           target: "#{Dir.home}/Library/Application Support/mac-control/Plugins/carte.mcplugin"
end
