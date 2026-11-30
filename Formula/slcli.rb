class Slcli < Formula
  desc "SystemLink Integrator CLI: Manage SystemLink test plan templates and workflows"
  homepage "https://github.com/ni-kismet/systemlink-cli"
  version "3.4.2"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/ni-kismet/systemlink-cli/releases/download/v3.4.2/slcli-macos-15-intel.tar.gz"
      sha256 "a571a6259d442072d13d475c50ca5b8356945953235005a341027760f9ba8c89"
    end

    on_arm do
      url "https://github.com/ni-kismet/systemlink-cli/releases/download/v3.4.2/slcli-macos.tar.gz"
      sha256 "2d65076bae75480c691318d39bea8c07448f31fd0c1c2b51274bbfbcf8dbd822"
    end
  end

  on_linux do
    url "https://github.com/ni-kismet/systemlink-cli/releases/download/v3.4.2/slcli-linux.tar.gz"
    sha256 "b0383ae988dc34d96c443620217e493600ebd89b7ede7eb1fe9b7c7766989db3"
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"slcli"
  end

  test do
    system "#{bin}/slcli", "--help"
  end
end
