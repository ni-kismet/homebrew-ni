class Slcli < Formula
  desc "SystemLink Integrator CLI: Manage SystemLink test plan templates and workflows"
  homepage "https://github.com/ni-kismet/systemlink-cli"
  version "3.22.4"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/ni-kismet/systemlink-cli/releases/download/v3.22.4/slcli-macos-15-intel.tar.gz"
      sha256 "072e5a6f925f53f898dde39a1e66ea4dd234cf67792121fb3efbd5a98a994e7c"
    end

    on_arm do
      url "https://github.com/ni-kismet/systemlink-cli/releases/download/v3.22.4/slcli-macos.tar.gz"
      sha256 "521d823bd1602e89c9b30e5e6701957df6347e025fceedd26c6d82c9c736cc79"
    end
  end

  on_linux do
    url "https://github.com/ni-kismet/systemlink-cli/releases/download/v3.22.4/slcli-linux.tar.gz"
    sha256 "123ecae5002f5e660fa6196bc6e7943c27a1f5cc92038ab41b023c658fe87de1"
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"slcli"
  end

  test do
    system "#{bin}/slcli", "--help"
  end
end
