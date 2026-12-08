cask "mac-control-plugin-demos" do
  version "1.3.0"
  sha256 "3f32f2ec6c89266906bab6054bb299c27db33a343e01c313b7b9290ec5033c08"

  url "https://github.com/LaButteRonde/homebrew-mac-control/releases/download/demos-#{version}/demos-#{version}.zip"
  name "Démos"
  desc "Fabriquer des vidéos de démo avec Claude ou Codex, retrouvées par projet et branche"
  homepage "https://github.com/LaButteRonde/homebrew-mac-control"

  depends_on formula: ["ffmpeg", "uv"]

  artifact "demos.mcplugin",
           target: "#{Dir.home}/Library/Application Support/mac-control/Plugins/demos.mcplugin"
end
