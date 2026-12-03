class Slcli < Formula
  desc "SystemLink Integrator CLI: Manage SystemLink test plan templates and workflows"
  homepage "https://github.com/ni-kismet/systemlink-cli"
  version "3.9.3"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/ni-kismet/systemlink-cli/releases/download/v3.9.3/slcli-macos-15-intel.tar.gz"
      sha256 "1956d8d2eb75374bc6c06dd1894cfa58a4436600bcb6663b8ff2c074068ffbd2"
    end

    on_arm do
      url "https://github.com/ni-kismet/systemlink-cli/releases/download/v3.9.3/slcli-macos.tar.gz"
      sha256 "dafb9175ddfa4afe190afc54bcb31157c3bb9de4b86c6c8b7f72492934984958"
    end
  end

  on_linux do
    url "https://github.com/ni-kismet/systemlink-cli/releases/download/v3.9.3/slcli-linux.tar.gz"
    sha256 "931f7a92d7c8d322c18ae07e3352c7cc2128b39ba5fc2e6d246753a349df1363"
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"slcli"
  end

  test do
    system "#{bin}/slcli", "--help"
  end
end
