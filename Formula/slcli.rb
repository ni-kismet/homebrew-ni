class Slcli < Formula
  desc "SystemLink Integrator CLI: Manage SystemLink test plan templates and workflows"
  homepage "https://github.com/ni-kismet/systemlink-cli"
  version "3.6.6"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/ni-kismet/systemlink-cli/releases/download/v3.6.6/slcli-macos-15-intel.tar.gz"
      sha256 "d8611c313d9633d76c0fcda5c66565ff895459b01036e6ecc140401e4a656514"
    end

    on_arm do
      url "https://github.com/ni-kismet/systemlink-cli/releases/download/v3.6.6/slcli-macos.tar.gz"
      sha256 "812e0ffddd24a0200c443748efc6058bdea0a0fcbb49f63f7f2099d705cf44e7"
    end
  end

  on_linux do
    url "https://github.com/ni-kismet/systemlink-cli/releases/download/v3.6.6/slcli-linux.tar.gz"
    sha256 "f40acf2d4b4543102a4f2f90feb12e06802584c48d152cb834c2106793e371d2"
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"slcli"
  end

  test do
    system "#{bin}/slcli", "--help"
  end
end
