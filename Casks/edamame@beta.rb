# typed: true
# frozen_string_literal: true

# The stable cask's template. The publish job (release_macos_standalone.yml)
# derives the beta channel's cask from it: the token takes the beta suffix,
# conflicts_with names this cask instead, and the caveat names the beta helper
# cask. tools/promote_release.sh makes the inverse change at promotion, so
# keep those three lines in the shape both steps match.

cask "edamame@beta" do
  version "2.4.2"
  sha256 "a367f7ababedfdbf59158d95fde6f3b0f77c4ab571dafe550a11728ddcf5d00b"

  url "https://github.com/edamametechnologies/edamame_security/releases/download/v#{version}/edamame-macos-#{version}.pkg"
  name "EDAMAME Security"
  desc "Desktop security application with full UI and enhanced capabilities"
  homepage "https://edamame.tech"

  conflicts_with cask: "edamame"

  pkg "edamame-macos-#{version}.pkg"

  uninstall script: {
    executable: "/Library/Application Support/EDAMAME/EDAMAME-Security/uninstall.sh",
    sudo:       true,
  }

  caveats <<~EOS
    EDAMAME Security requires admin privileges to install and uninstall.
    This package includes both EDAMAME Security and EDAMAME Helper.
    After installation, you can launch the app from Applications or use edamame_posture CLI.
    
    Note: For full functionality, also install EDAMAME Helper separately:
      brew install --cask edamametechnologies/tap/edamame-helper@beta

    EDAMAME Security is distributed under EDAMAME's terms:
      https://www.edamame.tech/terms-of-service/terms-of-service
  EOS
end

