class Slcli < Formula
  desc "SystemLink Integrator CLI: Manage SystemLink test plan templates and workflows"
  homepage "https://github.com/ni-kismet/systemlink-cli"
  version "3.21.0"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/ni-kismet/systemlink-cli/releases/download/v3.21.0/slcli-macos-15-intel.tar.gz"
      sha256 "d8079428701301dd4bbde78374ab61b277c37741aa3ee9f4ed1c340dd9fa456a"
    end

    on_arm do
      url "https://github.com/ni-kismet/systemlink-cli/releases/download/v3.21.0/slcli-macos.tar.gz"
      sha256 "5efb637f255e34f3453f1db369af33dcfc09e4fdcea96b88a8cfcc353b58e07a"
    end
  end

  on_linux do
    url "https://github.com/ni-kismet/systemlink-cli/releases/download/v3.21.0/slcli-linux.tar.gz"
    sha256 "85dc0f5a575137328b009030b2c929e15f1cbd8adc0b78f432403b3c9ad3f82d"
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"slcli"
  end

  test do
    system "#{bin}/slcli", "--help"
  end
end
