class Slcli < Formula
  desc "SystemLink Integrator CLI: Manage SystemLink test plan templates and workflows"
  homepage "https://github.com/ni-kismet/systemlink-cli"
  version "3.18.1"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/ni-kismet/systemlink-cli/releases/download/v3.18.1/slcli-macos-15-intel.tar.gz"
      sha256 "04f476d9a12d4a94887d512d31db7fd71f5b7ac8087a5c799e6210a562877682"
    end

    on_arm do
      url "https://github.com/ni-kismet/systemlink-cli/releases/download/v3.18.1/slcli-macos.tar.gz"
      sha256 "495e2f06de8bad034c99b5f9b68b7cd492fdfcf3c2d62101b5a5a96d11d3dc94"
    end
  end

  on_linux do
    url "https://github.com/ni-kismet/systemlink-cli/releases/download/v3.18.1/slcli-linux.tar.gz"
    sha256 "b2d316dba68475eab0afed1b7b262bf67fe054c81820e37a502f8601a6b0e857"
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"slcli"
  end

  test do
    system "#{bin}/slcli", "--help"
  end
end
