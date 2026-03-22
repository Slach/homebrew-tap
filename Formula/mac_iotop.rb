class MacIotop < Formula
  desc "Simple macOS disk I/O monitor — like iotop for macOS"
  homepage "https://github.com/Slach/mac_iotop"
  version "0.1.0"
  license "MIT"

  on_arm do
    url "https://github.com/Slach/mac_iotop/releases/download/v#{version}/mac_iotop-arm64"
    sha256 "c837206e2db00d20641afcd8a59d222c435e31a582176fa6d8e0b0ca95476329"
  end

  on_intel do
    url "https://github.com/Slach/mac_iotop/releases/download/v#{version}/mac_iotop-amd64"
    sha256 "6c71161fca8683a1329b8af7e166044cd434ec7101a3753dcf8b9b78a383547f"
  end

  def install
    binary = Hardware::CPU.arm? ? "mac_iotop-arm64" : "mac_iotop-amd64"
    bin.install binary => "mac_iotop"
  end

  test do
    assert_match "mac_iotop", shell_output("#{bin}/mac_iotop --help 2>&1", 1)
  end
end
