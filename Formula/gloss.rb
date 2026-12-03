class Gloss < Formula
  desc "Command glossary and alias helper"
  homepage "https://github.com/Architeg/gloss"
  version "0.1.2"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/Architeg/gloss/releases/download/v0.1.2/gloss-darwin-arm64.zip"
    sha256 "d3ec1ca0f48ac4055718ef07294c33088c56ddc6a2103e10ae7613e5c11080f7"
  elsif OS.mac? && Hardware::CPU.intel?
    url "https://github.com/Architeg/gloss/releases/download/v0.1.2/gloss-darwin-amd64.zip"
    sha256 "767f319df3a465b7268366cff10d11d27f23870795cfacbac8e37d574b98b668"
  elsif OS.linux? && Hardware::CPU.intel?
    url "https://github.com/Architeg/gloss/releases/download/v0.1.2/gloss-linux-amd64.zip"
    sha256 "13d5f9408fcf73527876c8cbfc6579a5facdea8682a466937370825d4843219f"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://github.com/Architeg/gloss/releases/download/v0.1.2/gloss-linux-arm64.zip"
    sha256 "984c44bb437fa630949986ea67d6e8336b5cdab27a515f4413cb82527f2d6ef9"
  end

  def install
    bin.install Dir["gloss-*"].first => "gloss"
  end

  test do
    assert_match "gloss #{version}", shell_output("#{bin}/gloss version")
  end
end
