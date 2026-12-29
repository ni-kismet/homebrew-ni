class Slcli < Formula
  desc "SystemLink Integrator CLI: Manage SystemLink test plan templates and workflows"
  homepage "https://github.com/ni-kismet/systemlink-cli"
  version "3.22.3"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/ni-kismet/systemlink-cli/releases/download/v3.22.3/slcli-macos-15-intel.tar.gz"
      sha256 "33e42fc47983203bf05b28152ec934b8c577e9329d21821bed6ab848589414c9"
    end

    on_arm do
      url "https://github.com/ni-kismet/systemlink-cli/releases/download/v3.22.3/slcli-macos.tar.gz"
      sha256 "262935ffc673699f5ab212c6a3f7a77976269f59f9ded883954766acfde21f7a"
    end
  end

  on_linux do
    url "https://github.com/ni-kismet/systemlink-cli/releases/download/v3.22.3/slcli-linux.tar.gz"
    sha256 "dc729da7233daf5f12382a492de4e1f8ca17bab8027be6a9ab7d28e68f5279a3"
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"slcli"
  end

  test do
    system "#{bin}/slcli", "--help"
  end
end
