cask "guacamole-rc" do
  version "1.0.2"
  sha256 "09e4415662cd54052ccfc2ec0ad09dac2be9603ee068a08ae7bd56c81735fc08"

  url "https://github.com/michaelishri/guacamole-rc/releases/download/v#{version}/guacamole.rayext"
  name "Guacamole for Raycast"
  desc "Connect to Apache Guacamole hosts from Raycast with TOTP MFA"
  homepage "https://github.com/michaelishri/guacamole-rc"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on cask: "raycast"
  depends_on macos: :ventura

  container type: :naked

  artifact "guacamole.rayext"

  caveats <<~EOS
    Guacamole is a Raycast extension, not a standalone app. To install it:

    1. Open Raycast and run the "Import Extension" command.
    2. Select the downloaded extension file:
         #{staged_path}/guacamole.rayext

    Then run "Manage Instances" in Raycast to add your Guacamole
    server. Locally imported extensions are not auto-updated:
    run `brew upgrade --cask guacamole-rc` and import again to update.
    Remove the extension any time via Raycast's Manage Extensions.
  EOS
end
