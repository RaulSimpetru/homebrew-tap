class Kiprim < Formula
  desc "CLI for KIPRIM DC310S/DC605S bench power supplies over USB serial"
  homepage "https://github.com/RaulSimpetru/kiprim-rs"
  url "https://github.com/RaulSimpetru/kiprim-rs/archive/refs/tags/v0.1.1.tar.gz"
  sha256 "8316f80d2ebcb6a779f9af8089a9ff64fa0a0b5bc7e690d5b82c1bc4754cff20"
  license "MIT"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match "usage: kiprim", shell_output("#{bin}/kiprim --help")
  end
end
