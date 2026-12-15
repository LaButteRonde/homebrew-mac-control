cask "mac-control-plugin-carte" do
  version "1.2.0"
  sha256 "4e0fbd189775584e138f35064707e8844e8b7e6404cbe31f0def06d6c24e5d5b"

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
