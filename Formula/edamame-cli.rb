class EdamameCli < Formula
  desc "EDAMAME CLI interface to EDAMAME Posture service"
  homepage "https://edamame.tech"
  url "https://github.com/edamametechnologies/edamame_cli/releases/download/v2.4.2/edamame_cli-2.4.2-universal-apple-darwin"
  sha256 "f6ca0c562be50f640883d7616b262657cb04b16547c67dee1ef522fcf137ba97"
  version "2.4.2"
  # The source code of EDAMAME CLI is licensed under the Apache License 2.0. The
  # distributed binaries also contain the EDAMAME core, which is distributed
  # under EDAMAME's terms: https://www.edamame.tech/terms-of-service/terms-of-service
  license all_of: ["Apache-2.0", :cannot_represent]

  resource "third-party-notices" do
    url "https://github.com/edamametechnologies/edamame_cli/releases/download/v2.4.2/third-party-notices-edamame_cli-2.4.2-universal-apple-darwin.txt"
    sha256 "7db14dab9fc903e0b62ee13038b32f50e8b86217e92b715322b8831b2386fa09"
  end

  def install
    bin.install "edamame_cli-#{version}-universal-apple-darwin" => "edamame_cli"
    resource("third-party-notices").stage do
      doc.install Dir["third-party-notices-*.txt"].first => "third-party-notices.txt"
    end
  end

  test do
    system "#{bin}/edamame_cli", "--help"
  end
end



