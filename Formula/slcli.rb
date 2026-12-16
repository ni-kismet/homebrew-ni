class Slcli < Formula
  desc "SystemLink Integrator CLI: Manage SystemLink test plan templates and workflows"
  homepage "https://github.com/ni-kismet/systemlink-cli"
  version "3.20.0"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/ni-kismet/systemlink-cli/releases/download/v3.20.0/slcli-macos-15-intel.tar.gz"
      sha256 "91ec04b054e8a5a0fee5d0906f656f3b40f64a0fa92a1f358d90bc18578f46db"
    end

    on_arm do
      url "https://github.com/ni-kismet/systemlink-cli/releases/download/v3.20.0/slcli-macos.tar.gz"
      sha256 "de76b8dfa48b3f10cfa02826286c90fd01a51adfb01f848ce13756e3a0e56373"
    end
  end

  on_linux do
    url "https://github.com/ni-kismet/systemlink-cli/releases/download/v3.20.0/slcli-linux.tar.gz"
    sha256 "9eb86da74068936344cf9576d7a710202437214e6979cc5c60ca25ed40d4b207"
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"slcli"
  end

  test do
    system "#{bin}/slcli", "--help"
  end
end
