class Slcli < Formula
  desc "SystemLink Integrator CLI: Manage SystemLink test plan templates and workflows"
  homepage "https://github.com/ni-kismet/systemlink-cli"
  version "3.12.3"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/ni-kismet/systemlink-cli/releases/download/v3.12.3/slcli-macos-15-intel.tar.gz"
      sha256 "fe84f46bf90c84cfd52210d0940ba288f327f3ab04cdd0bd605549aa17ccd06a"
    end

    on_arm do
      url "https://github.com/ni-kismet/systemlink-cli/releases/download/v3.12.3/slcli-macos.tar.gz"
      sha256 "deae433307f29787c8aeaa5836763eeb396e286c1883957c04a64ba992335eff"
    end
  end

  on_linux do
    url "https://github.com/ni-kismet/systemlink-cli/releases/download/v3.12.3/slcli-linux.tar.gz"
    sha256 "0e099626c163722221bb6983613ed8c345159cb3335ada151a3b1d300eb8c76b"
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"slcli"
  end

  test do
    system "#{bin}/slcli", "--help"
  end
end
