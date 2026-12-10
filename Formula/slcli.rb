class Slcli < Formula
  desc "SystemLink Integrator CLI: Manage SystemLink test plan templates and workflows"
  homepage "https://github.com/ni-kismet/systemlink-cli"
  version "3.15.0"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/ni-kismet/systemlink-cli/releases/download/v3.15.0/slcli-macos-15-intel.tar.gz"
      sha256 "2bd336689061ed03f600b0ec0efcaacb97326d6af03ce3549f9816c3fde5c861"
    end

    on_arm do
      url "https://github.com/ni-kismet/systemlink-cli/releases/download/v3.15.0/slcli-macos.tar.gz"
      sha256 "631fa3b6b87e1f8d664af6fb774348e3f3a8a1d1eb8a7517bcf9e943501b20f9"
    end
  end

  on_linux do
    url "https://github.com/ni-kismet/systemlink-cli/releases/download/v3.15.0/slcli-linux.tar.gz"
    sha256 "46eea3e28e55e19aa15c9257281387bf526675f94f969a7e8a3f72c076eaed36"
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"slcli"
  end

  test do
    system "#{bin}/slcli", "--help"
  end
end
