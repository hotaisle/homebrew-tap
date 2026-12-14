# This is a template file used to generate the brew formula.
# https://github.com/hotaisle/homebrew-tap/blob/main/Formula/hotaisle.rb
class Hotaisle < Formula
  desc "Hot Aisle CLI tool"
  homepage "https://github.com/hotaisle/hotaisle-cli"
  version "v3.0.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/hotaisle/hotaisle-cli/releases/download/v3.0.0/hotaisle-cli-v3.0.0-darwin-arm64.tar.gz"
      sha256 "2982fed4c0f8b5c643c6c6775dec4175d4b3e16e2b8bb27afc8f4e2505202a84"
    else
      url "https://github.com/hotaisle/hotaisle-cli/releases/download/v3.0.0/hotaisle-cli-v3.0.0-darwin-amd64.tar.gz"
      sha256 "b7bb8b56bfa5f216266fa1ae9385f7373b2cbfe9c296e2b58483072cad953668"
    end
  end

  def install
    if Hardware::CPU.arm?
      bin.install "hotaisle-cli-v3.0.0-darwin-arm64" => "hotaisle"
    else
      bin.install "hotaisle-cli-v3.0.0-darwin-amd64" => "hotaisle"
    end
  end

  test do
    system "#{bin}/hotaisle"
    assert_match version.to_s, shell_output("#{bin}/hotaisle --version")
  end
end
