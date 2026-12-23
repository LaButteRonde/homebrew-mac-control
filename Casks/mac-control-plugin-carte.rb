cask "mac-control-plugin-carte" do
  version "1.3.1"
  sha256 "001186e1a8342060c5c27a2c4d974e7da4130898849466534c07f39a12fa0431"

  url "https://github.com/LaButteRonde/mac-control-plugin-carte/releases/download/carte-#{version}/carte-#{version}.zip"
  name "Carte"
  desc "La carte de décisions dans le navigateur : l'app démarre avec le plugin, montre les cartes d'un dossier, et c'est ton agent qui les écrit."
  homepage "https://github.com/LaButteRonde/mac-control-plugin-carte"

  depends_on formula: "node"

  artifact "carte.mcplugin",
           target: "#{Dir.home}/Library/Application Support/mac-control/Plugins/carte.mcplugin"

  uninstall_preflight do
    if %w[uninstall remove rm].include?(Homebrew.running_command.to_s)
      app = ["/Applications/Mac Control.app", "#{Dir.home}/Applications/Mac Control.app"]
            .find { |path| File.exist?("#{path}/Contents/Info.plist") }
      plist = app ? File.read("#{app}/Contents/Info.plist") : ""
      installed = plist[%r{<key>CFBundleShortVersionString</key>\s*<string>([^<]+)</string>}, 1]
      if installed && Gem::Version.new(installed) >= Gem::Version.new("1.26.0")
        said = system_command "#{app}/Contents/MacOS/MacControl", args: ["preparer-suppression", "carte.mcplugin"],
                                                                    must_succeed: false
        raise ::Cask::CaskError, said.stdout.strip if said.exit_status == 3
      end
    end
  end
end
