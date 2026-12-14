class Slcli < Formula
  desc "SystemLink Integrator CLI: Manage SystemLink test plan templates and workflows"
  homepage "https://github.com/ni-kismet/systemlink-cli"
  version "3.17.0"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/ni-kismet/systemlink-cli/releases/download/v3.17.0/slcli-macos-15-intel.tar.gz"
      sha256 "87ec9db67c9a35b370de6ca96c9f04b9f62c2f5635ddd91b6533716a93db6d05"
    end

    on_arm do
      url "https://github.com/ni-kismet/systemlink-cli/releases/download/v3.17.0/slcli-macos.tar.gz"
      sha256 "181cb98e8b90423c32d528eb4199c2f1f4aa39f30442a47a3b8fbd7ef654fe62"
    end
  end

  on_linux do
    url "https://github.com/ni-kismet/systemlink-cli/releases/download/v3.17.0/slcli-linux.tar.gz"
    sha256 "ac07930a9d92574caddf4c887e8ab4e192d75b86c44328aa87b6d6cd6d8da0a4"
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"slcli"
  end

  test do
    system "#{bin}/slcli", "--help"
  end
end
