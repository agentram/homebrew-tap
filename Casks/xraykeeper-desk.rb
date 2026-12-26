cask "xraykeeper-desk" do
  arch arm: "arm64", intel: "amd64"

  version "0.16.0"
  sha256 arm:   "99710c74399ee2df5fc9097f3865b903d02bb6c5a79da933a4b854e44a7acba2",
         intel: "a6b7cb4ed07bbf35966ec39d3b641cc10b79946ee90a5bd7df17921279e343ae"

  url "https://github.com/agentram/xraykeeper-desk/releases/download/#{version}/xraykeeper-desk-macos-#{arch}.tar.gz"
  name "XrayKeeper Desk"
  desc "Console for your own Xray servers"
  homepage "https://github.com/agentram/xraykeeper-desk"

  depends_on macos: :ventura

  app "XrayKeeper Desk.app"

  caveats <<~EOS
    The app is not notarized by Apple, so macOS blocks its first start.
    Open System Settings > Privacy & Security and select "Open Anyway".

    Your servers, users and keys stay in ~/.xraykeeper when you uninstall the app.
  EOS
end
