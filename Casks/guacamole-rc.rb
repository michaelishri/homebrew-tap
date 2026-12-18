cask "guacamole-rc" do
  version "1.0.0"
  sha256 "99acad5fe2034e6c54cab19a905ef4adaad3f39ff01d49daee5dc76909d5875b"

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
