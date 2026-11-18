# This is a template file used to generate the brew formula.
# https://github.com/hotaisle/homebrew-tap/blob/main/Formula/hotaisle.rb
class Hotaisle < Formula
  desc "Hot Aisle CLI tool"
  homepage "https://github.com/hotaisle/hotaisle-cli"
  version "v2.0.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/hotaisle/hotaisle-cli/releases/download/v2.0.0/hotaisle-cli-v2.0.0-darwin-arm64.tar.gz"
      sha256 "2951fbc97022e58dc09c1888104dade15fcd214a268069409017765371f8472b"
    else
      url "https://github.com/hotaisle/hotaisle-cli/releases/download/v2.0.0/hotaisle-cli-v2.0.0-darwin-amd64.tar.gz"
      sha256 "621990bbb0fb3c0e459c672030a745f54121613dd5e899dc7f7e054e47c9c3d6"
    end
  end

  def install
    if Hardware::CPU.arm?
      bin.install "hotaisle-cli-v2.0.0-darwin-arm64" => "hotaisle"
    else
      bin.install "hotaisle-cli-v2.0.0-darwin-amd64" => "hotaisle"
    end
  end

  test do
    system "#{bin}/hotaisle"
    assert_match version.to_s, shell_output("#{bin}/hotaisle --version")
  end
end
