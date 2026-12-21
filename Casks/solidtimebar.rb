cask "solidtimebar" do
  version "1.0.2"
  sha256 "b77bdb75039d63dd0db98537b3a104d7b63d9006f5d74f921eed8754b6c899bb"

  url "https://github.com/CodingOnBush/SolidtimeBar/releases/download/v#{version}/SolidtimeBar.zip"
  name "SolidtimeBar"
  desc "Menu bar app to control your Solidtime timer"
  homepage "https://github.com/CodingOnBush/SolidtimeBar"

  depends_on macos: :sonoma

  app "SolidtimeBar.app"

  # L'app est signée ad hoc, pas notarisée : on retire la quarantaine pour que Gatekeeper ne la bloque pas.
  postflight_steps do
    run "/usr/bin/xattr",
        args:           ["-dr", "com.apple.quarantine", "{{appdir}}/SolidtimeBar.app"],
        writable_paths: ["{{appdir}}/SolidtimeBar.app"]
  end

  uninstall quit: "local.solidtimebar"

  zap trash: "~/Library/Preferences/local.solidtimebar.plist"
end
