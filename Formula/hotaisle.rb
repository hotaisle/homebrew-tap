# This is a template file used to generate the brew formula.
# https://github.com/hotaisle/homebrew-tap/blob/main/Formula/hotaisle.rb
class Hotaisle < Formula
  desc "Hot Aisle CLI tool"
  homepage "https://github.com/hotaisle/hotaisle-cli"
  version "v1.0.3"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/hotaisle/hotaisle-cli/releases/download/v1.0.3/hotaisle-cli-v1.0.3-darwin-arm64.tar.gz"
      sha256 "6b66ee227b1dfad20d8a4fc697d9a1fd456c0ab39c3f8daba03c5433457b3fc0"
    else
      url "https://github.com/hotaisle/hotaisle-cli/releases/download/v1.0.3/hotaisle-cli-v1.0.3-darwin-amd64.tar.gz"
      sha256 "29f5467f93828ed1534d523d20fd92f2c820e815e927ed5249fae09b4eadf279"
    end
  end

  def install
    if Hardware::CPU.arm?
      bin.install "hotaisle-cli-v1.0.3-darwin-arm64" => "hotaisle"
    else
      bin.install "hotaisle-cli-v1.0.3-darwin-amd64" => "hotaisle"
    end
  end

  test do
    system "#{bin}/hotaisle"
    assert_match version.to_s, shell_output("#{bin}/hotaisle --version")
  end
end
