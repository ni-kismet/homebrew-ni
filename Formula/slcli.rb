class Slcli < Formula
  desc "SystemLink Integrator CLI: Manage SystemLink test plan templates and workflows"
  homepage "https://github.com/ni-kismet/systemlink-cli"
  version "3.22.9"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/ni-kismet/systemlink-cli/releases/download/v3.22.9/slcli-macos-15-intel.tar.gz"
      sha256 "c3f30bb610621ae032a2df2e13d43b421e6869f57d86bc00816ba094a77bfe1a"
    end

    on_arm do
      url "https://github.com/ni-kismet/systemlink-cli/releases/download/v3.22.9/slcli-macos.tar.gz"
      sha256 "b5b2e5de09cac28ef7177a5d83f144e09be292e1d4d18b9b2ac799fc4e20dea8"
    end
  end

  on_linux do
    url "https://github.com/ni-kismet/systemlink-cli/releases/download/v3.22.9/slcli-linux.tar.gz"
    sha256 "d1541008c01db722c39a95f6d7118a4439613f3bcb4e4a09c722d38aada1e3bb"
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"slcli"
  end

  test do
    system "#{bin}/slcli", "--help"
  end
end
