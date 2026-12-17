class Slcli < Formula
  desc "SystemLink Integrator CLI: Manage SystemLink test plan templates and workflows"
  homepage "https://github.com/ni-kismet/systemlink-cli"
  version "3.22.2"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/ni-kismet/systemlink-cli/releases/download/v3.22.2/slcli-macos-15-intel.tar.gz"
      sha256 "82cd2da05502268983d72627b4b0202261952bd68835a84eb1c50e634a3f2137"
    end

    on_arm do
      url "https://github.com/ni-kismet/systemlink-cli/releases/download/v3.22.2/slcli-macos.tar.gz"
      sha256 "2361da828ed775f3fe1b9f333a8220071c60d3a806e5f25037af125cdfcd98bf"
    end
  end

  on_linux do
    url "https://github.com/ni-kismet/systemlink-cli/releases/download/v3.22.2/slcli-linux.tar.gz"
    sha256 "20ecc698a99419a9ab8d6bd0237d8fd9dcd4a623c20ca9db80cf4e5309ef22df"
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"slcli"
  end

  test do
    system "#{bin}/slcli", "--help"
  end
end
