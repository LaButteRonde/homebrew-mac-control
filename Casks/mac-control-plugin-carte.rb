cask "mac-control-plugin-carte" do
  version "1.19.1"
  sha256 "58fb98c060813faefd5b34d65d234e332fbb8c58f57e8ee9e6f0bc22c740b99f"

  url "https://github.com/LaButteRonde/mac-control-plugin-carte/releases/download/carte-#{version}/carte-#{version}.zip"
  name "Carte"
  desc "La carte de décisions dans le navigateur : l'app démarre avec le plugin, montre les cartes d'un dossier, et c'est ton agent qui les écrit."
  homepage "https://github.com/LaButteRonde/mac-control-plugin-carte"

  depends_on formula: "node"

  artifact "carte.mcplugin",
           target: "#{Dir.home}/Library/Application Support/mac-control/Plugins/carte.mcplugin"
end
