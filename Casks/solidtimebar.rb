cask "solidtimebar" do
  version "1.0.1"
  sha256 "113bc51d2dc00e63f31e44be36fb32ceb0bc9dea62cb308ae8acef3f4528e692"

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
