class Slcli < Formula
  desc "SystemLink Integrator CLI: Manage SystemLink test plan templates and workflows"
  homepage "https://github.com/ni-kismet/systemlink-cli"
  version "3.12.2"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/ni-kismet/systemlink-cli/releases/download/v3.12.2/slcli-macos-15-intel.tar.gz"
      sha256 "13b285ba30852ebbea4329e8887bce5092168f076f428873ce9182f3bb9af67c"
    end

    on_arm do
      url "https://github.com/ni-kismet/systemlink-cli/releases/download/v3.12.2/slcli-macos.tar.gz"
      sha256 "5eb582e07e122ae2c288f3f90f59bcd885d11da0ef75bf2e30f2fc5fcf2a8358"
    end
  end

  on_linux do
    url "https://github.com/ni-kismet/systemlink-cli/releases/download/v3.12.2/slcli-linux.tar.gz"
    sha256 "c85cfa65212674f9b31787eb525024c6d6c03a8ee702aedb1a277a68d5267c75"
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"slcli"
  end

  test do
    system "#{bin}/slcli", "--help"
  end
end
