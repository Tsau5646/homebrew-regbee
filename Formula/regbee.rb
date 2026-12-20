class Regbee < Formula
  desc "Modbus register explorer: GUI and command-line (TCP, RTU, RTU over TCP)"
  homepage "https://github.com/Tsau5646/Regbee"
  url "https://github.com/Tsau5646/Regbee.git",
      tag:      "v0.2.0",
      revision: "0ee8117d0aec20ef7b33f923e12778fc626b2fc1"
  license "GPL-3.0-or-later"
  head "https://github.com/Tsau5646/Regbee.git", branch: "main"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args, "--features", "gui"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/regbee --version")
    assert_path_exists bin/"regbee-gui"
  end
end
