class Slcli < Formula
  desc "SystemLink Integrator CLI: Manage SystemLink test plan templates and workflows"
  homepage "https://github.com/ni-kismet/systemlink-cli"
  version "3.19.1"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/ni-kismet/systemlink-cli/releases/download/v3.19.1/slcli-macos-15-intel.tar.gz"
      sha256 "b1c479a0ee6a9cf6605a064f817393c9471c207e023cbb610df99ab6ed1e10c7"
    end

    on_arm do
      url "https://github.com/ni-kismet/systemlink-cli/releases/download/v3.19.1/slcli-macos.tar.gz"
      sha256 "282f0918edfe5c3418d622f14985536c51841ec846cc6d2dcd4512ed44603788"
    end
  end

  on_linux do
    url "https://github.com/ni-kismet/systemlink-cli/releases/download/v3.19.1/slcli-linux.tar.gz"
    sha256 "c1f56bfba26867c8162376cfcdb5d3af559884d5a6af739f40abc3b43e9fbbf8"
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"slcli"
  end

  test do
    system "#{bin}/slcli", "--help"
  end
end
