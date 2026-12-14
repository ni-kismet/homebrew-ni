class Slcli < Formula
  desc "SystemLink Integrator CLI: Manage SystemLink test plan templates and workflows"
  homepage "https://github.com/ni-kismet/systemlink-cli"
  version "3.18.0"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/ni-kismet/systemlink-cli/releases/download/v3.18.0/slcli-macos-15-intel.tar.gz"
      sha256 "75a50f0d35c39cc38a80c07b07503c50b8524d017a7344de835e5a41a4db0ddc"
    end

    on_arm do
      url "https://github.com/ni-kismet/systemlink-cli/releases/download/v3.18.0/slcli-macos.tar.gz"
      sha256 "6017c95ac82dee8c73276e09a8988513bf3c52b2c92f939aa042e71b8f0c73c3"
    end
  end

  on_linux do
    url "https://github.com/ni-kismet/systemlink-cli/releases/download/v3.18.0/slcli-linux.tar.gz"
    sha256 "beaaf0151b37639a11e3bf22d77f991563ff3d227e34e3675fb0c6ffe4a4e1c8"
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"slcli"
  end

  test do
    system "#{bin}/slcli", "--help"
  end
end
