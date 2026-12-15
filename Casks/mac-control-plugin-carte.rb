cask "mac-control-plugin-carte" do
  version "1.0.0"
  sha256 "04a598bdb92a27d0c7969d172d8b65ea9440b37bf451dc50097cbaf8899b825f"

  url "https://github.com/LaButteRonde/homebrew-mac-control/releases/download/carte-#{version}/carte-#{version}.zip"
  name "Carte"
  desc "La carte de décisions dans le navigateur, démarrée et réglée depuis Mac Control"
  homepage "https://github.com/LaButteRonde/homebrew-mac-control"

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
