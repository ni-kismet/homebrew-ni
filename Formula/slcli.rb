class Slcli < Formula
  desc "SystemLink Integrator CLI: Manage SystemLink test plan templates and workflows"
  homepage "https://github.com/ni-kismet/systemlink-cli"
  version "3.10.2"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/ni-kismet/systemlink-cli/releases/download/v3.10.2/slcli-macos-15-intel.tar.gz"
      sha256 "8b4f788f8051dd9ba7ea19bf7327992b00beacdb9bee9450b283c5b751d704b3"
    end

    on_arm do
      url "https://github.com/ni-kismet/systemlink-cli/releases/download/v3.10.2/slcli-macos.tar.gz"
      sha256 "c04a01d68eaf1fd968084719ef5c1dfe751105aeffb711642ed8ed6e9010a841"
    end
  end

  on_linux do
    url "https://github.com/ni-kismet/systemlink-cli/releases/download/v3.10.2/slcli-linux.tar.gz"
    sha256 "cc9cc69fb01bc369ae995a712e08dda7ce83fa3859d28d97a01a54f43720a876"
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"slcli"
  end

  test do
    system "#{bin}/slcli", "--help"
  end
end
