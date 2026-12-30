# typed: true
# frozen_string_literal: true

# The stable cask's template. The publish job (release_macos_standalone.yml)
# derives the beta channel's cask from it: the token takes the beta suffix,
# conflicts_with names this cask instead, and the caveat names the beta helper
# cask. tools/promote_release.sh makes the inverse change at promotion, so
# keep those three lines in the shape both steps match.

cask "edamame@beta" do
  version "2.4.1"
  sha256 "24acc1c69c11168017458033604c22e6e7d61277ef99dbec5f5057cb8bc49da2"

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

