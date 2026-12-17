class Slcli < Formula
  desc "SystemLink Integrator CLI: Manage SystemLink test plan templates and workflows"
  homepage "https://github.com/ni-kismet/systemlink-cli"
  version "3.22.1"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/ni-kismet/systemlink-cli/releases/download/v3.22.1/slcli-macos-15-intel.tar.gz"
      sha256 "fda17646f873d33ee27d930623b5e80914d037a1bc60dbe42ae055dfa783f920"
    end

    on_arm do
      url "https://github.com/ni-kismet/systemlink-cli/releases/download/v3.22.1/slcli-macos.tar.gz"
      sha256 "9ac0e3708cc1b5b35fd2b6a467a0bf8761ada72ad7151deb1e665d31568b3999"
    end
  end

  on_linux do
    url "https://github.com/ni-kismet/systemlink-cli/releases/download/v3.22.1/slcli-linux.tar.gz"
    sha256 "b2a83a2cc64a8a20cc9f667ec8cc4492642a5551adf6cc6e288bf9dd9e95f890"
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"slcli"
  end

  test do
    system "#{bin}/slcli", "--help"
  end
end
