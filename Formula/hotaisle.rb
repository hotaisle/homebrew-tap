# This is a template file used to generate the brew formula.
# https://github.com/hotaisle/homebrew-tap/blob/main/Formula/hotaisle.rb
class Hotaisle < Formula
  desc "Hot Aisle CLI tool"
  homepage "https://github.com/hotaisle/hotaisle-cli"
  version "v3.0.1"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/hotaisle/hotaisle-cli/releases/download/v3.0.1/hotaisle-cli-v3.0.1-darwin-arm64.tar.gz"
      sha256 "f9b0b2472c0f2b34058a3a93cc550befd4926855e5f2f0da0a135012047d1c31"
    else
      url "https://github.com/hotaisle/hotaisle-cli/releases/download/v3.0.1/hotaisle-cli-v3.0.1-darwin-amd64.tar.gz"
      sha256 "8c2b601cbc30cd0e70a5c62a2d6d4ef39b075498b255631b2572aae9f7f23b17"
    end
  end

  def install
    if Hardware::CPU.arm?
      bin.install "hotaisle-cli-v3.0.1-darwin-arm64" => "hotaisle"
    else
      bin.install "hotaisle-cli-v3.0.1-darwin-amd64" => "hotaisle"
    end
  end

  test do
    system "#{bin}/hotaisle"
    assert_match version.to_s, shell_output("#{bin}/hotaisle --version")
  end
end
