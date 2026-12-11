class Slcli < Formula
  desc "SystemLink Integrator CLI: Manage SystemLink test plan templates and workflows"
  homepage "https://github.com/ni-kismet/systemlink-cli"
  version "3.15.1"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/ni-kismet/systemlink-cli/releases/download/v3.15.1/slcli-macos-15-intel.tar.gz"
      sha256 "f39417224cda40bc0c945398683f70cb22be4e3dc4963fc74a6b72749cb2a654"
    end

    on_arm do
      url "https://github.com/ni-kismet/systemlink-cli/releases/download/v3.15.1/slcli-macos.tar.gz"
      sha256 "50a0c75dfefa027c7fa9c777c87d5b798cf4bd8bd08bafa8fb01b74d1d3e5eb7"
    end
  end

  on_linux do
    url "https://github.com/ni-kismet/systemlink-cli/releases/download/v3.15.1/slcli-linux.tar.gz"
    sha256 "33a218cc88621aba0bb8e8ca66ff74b89124b5a827b5ba52bbf07a0f3943c7c3"
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"slcli"
  end

  test do
    system "#{bin}/slcli", "--help"
  end
end
