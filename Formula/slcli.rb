class Slcli < Formula
  desc "SystemLink Integrator CLI: Manage SystemLink test plan templates and workflows"
  homepage "https://github.com/ni-kismet/systemlink-cli"
  version "3.5.1"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/ni-kismet/systemlink-cli/releases/download/v3.5.1/slcli-macos-15-intel.tar.gz"
      sha256 "cc9227db122e7425c0d5a3aaf4738adb922f9930798750fe6ea29639a2615666"
    end

    on_arm do
      url "https://github.com/ni-kismet/systemlink-cli/releases/download/v3.5.1/slcli-macos.tar.gz"
      sha256 "790af1da4303094fe7dfdb39ad6b5ffe6538e2c37e95d36366009493ba8e1a1b"
    end
  end

  on_linux do
    url "https://github.com/ni-kismet/systemlink-cli/releases/download/v3.5.1/slcli-linux.tar.gz"
    sha256 "49f422bad8c8bf948d84bf45b9ab1308fb7faf649003bfd22be3f2cb3ceb933e"
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"slcli"
  end

  test do
    system "#{bin}/slcli", "--help"
  end
end
