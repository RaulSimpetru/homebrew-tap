class Kiprim < Formula
  desc "CLI for KIPRIM DC310S/DC605S bench power supplies over USB serial"
  homepage "https://github.com/RaulSimpetru/kiprim-rs"
  url "https://github.com/RaulSimpetru/kiprim-rs/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "a7c8567bce75219cd2f11c8e84c8164a0ff545720093538f7cfb1cbc753b6216"
  license "MIT"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match "usage: kiprim", shell_output("#{bin}/kiprim --help")
  end
end
