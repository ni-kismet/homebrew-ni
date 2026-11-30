class Slcli < Formula
  desc "SystemLink Integrator CLI: Manage SystemLink test plan templates and workflows"
  homepage "https://github.com/ni-kismet/systemlink-cli"
  version "3.4.3"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/ni-kismet/systemlink-cli/releases/download/v3.4.3/slcli-macos-15-intel.tar.gz"
      sha256 "2866389632e39337d9911bf81aa7f6c6e74bb047432c2bdaf7f787e207aa950f"
    end

    on_arm do
      url "https://github.com/ni-kismet/systemlink-cli/releases/download/v3.4.3/slcli-macos.tar.gz"
      sha256 "b2f7e0a28f64c2000617421aa0c8394a38ecd40673bd93b14c385206012ca01c"
    end
  end

  on_linux do
    url "https://github.com/ni-kismet/systemlink-cli/releases/download/v3.4.3/slcli-linux.tar.gz"
    sha256 "6a7e274dab2a80a3770f01f72e97c6245f67b911ae38c6f581f67b14dcd2fc92"
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"slcli"
  end

  test do
    system "#{bin}/slcli", "--help"
  end
end
