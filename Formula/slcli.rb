class Slcli < Formula
  desc "SystemLink Integrator CLI: Manage SystemLink test plan templates and workflows"
  homepage "https://github.com/ni-kismet/systemlink-cli"
  version "3.22.5"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/ni-kismet/systemlink-cli/releases/download/v3.22.5/slcli-macos-15-intel.tar.gz"
      sha256 "5c33707416f178e921e34ee6cff4caf204c469ca920de175149afddbbc021776"
    end

    on_arm do
      url "https://github.com/ni-kismet/systemlink-cli/releases/download/v3.22.5/slcli-macos.tar.gz"
      sha256 "176980adea3b5a49d5c0cb8123716e70cc68c0029064d29a469fa0aa88907ad9"
    end
  end

  on_linux do
    url "https://github.com/ni-kismet/systemlink-cli/releases/download/v3.22.5/slcli-linux.tar.gz"
    sha256 "176664f8355196e2eef95a12ec96fdab4f082f17dd1fc3a17ec6c24b716b0882"
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"slcli"
  end

  test do
    system "#{bin}/slcli", "--help"
  end
end
