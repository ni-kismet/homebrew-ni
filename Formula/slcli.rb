class Slcli < Formula
  desc "SystemLink Integrator CLI: Manage SystemLink test plan templates and workflows"
  homepage "https://github.com/ni-kismet/systemlink-cli"
  version "3.9.2"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/ni-kismet/systemlink-cli/releases/download/v3.9.2/slcli-macos-15-intel.tar.gz"
      sha256 "323c87f36218d621b7fac6197f46264ca000361a1421531e9914c2959a5a3105"
    end

    on_arm do
      url "https://github.com/ni-kismet/systemlink-cli/releases/download/v3.9.2/slcli-macos.tar.gz"
      sha256 "b2606167a2778a75f179e72fbede05a82b92a2ad3c523024d193e99651d8e2cc"
    end
  end

  on_linux do
    url "https://github.com/ni-kismet/systemlink-cli/releases/download/v3.9.2/slcli-linux.tar.gz"
    sha256 "571a12c523b44518a541d1612e694d07c3bfd1b3badf3a3ae9dd61846d90fb8d"
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"slcli"
  end

  test do
    system "#{bin}/slcli", "--help"
  end
end
