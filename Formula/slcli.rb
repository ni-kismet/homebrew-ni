class Slcli < Formula
  desc "SystemLink Integrator CLI: Manage SystemLink test plan templates and workflows"
  homepage "https://github.com/ni-kismet/systemlink-cli"
  version "3.10.1"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/ni-kismet/systemlink-cli/releases/download/v3.10.1/slcli-macos-15-intel.tar.gz"
      sha256 "451b4ade7e1067b1562e614a57bc621372a2f46de81c2bd97e888c2f873ea520"
    end

    on_arm do
      url "https://github.com/ni-kismet/systemlink-cli/releases/download/v3.10.1/slcli-macos.tar.gz"
      sha256 "1fad5af4aa59545322f48d028fba52f47fecc2fef8141b861ce9c3fa63778d8d"
    end
  end

  on_linux do
    url "https://github.com/ni-kismet/systemlink-cli/releases/download/v3.10.1/slcli-linux.tar.gz"
    sha256 "5de9d9c38abf54e626f4bb1f0ef288b9c63c8df45b3065cacbcc24977b422882"
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"slcli"
  end

  test do
    system "#{bin}/slcli", "--help"
  end
end
