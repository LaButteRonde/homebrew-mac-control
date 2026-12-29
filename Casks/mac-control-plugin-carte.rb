cask "mac-control-plugin-carte" do
  version "1.11.0"
  sha256 "0b780e7993d89b2d6546180e44a40ae69040be95a1fd9bb56ca06fce0157c604"

  url "https://github.com/LaButteRonde/mac-control-plugin-carte/releases/download/carte-#{version}/carte-#{version}.zip"
  name "Carte"
  desc "La carte de décisions dans le navigateur : l'app démarre avec le plugin, montre les cartes d'un dossier, et c'est ton agent qui les écrit."
  homepage "https://github.com/LaButteRonde/mac-control-plugin-carte"

  depends_on formula: "node"

  artifact "carte.mcplugin",
           target: "#{Dir.home}/Library/Application Support/mac-control/Plugins/carte.mcplugin"
end
