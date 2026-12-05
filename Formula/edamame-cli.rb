class EdamameCli < Formula
  desc "EDAMAME CLI interface to EDAMAME Posture service"
  homepage "https://edamame.tech"
  url "https://github.com/edamametechnologies/edamame_cli/releases/download/v2.3.4/edamame_cli-2.3.4-universal-apple-darwin"
  sha256 "4881fbd4e4a0826b429f9b4cb7bf5c55d78d86bbae39efabea50474502ffcfc9"
  version "2.3.4"
  license "Apache-2.0"

  def install
    bin.install "edamame_cli-#{version}-universal-apple-darwin" => "edamame_cli"
  end

  test do
    system "#{bin}/edamame_cli", "--help"
  end
end



