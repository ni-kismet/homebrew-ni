class Slcli < Formula
  desc "SystemLink Integrator CLI: Manage SystemLink test plan templates and workflows"
  homepage "https://github.com/ni-kismet/systemlink-cli"
  version "3.16.2"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/ni-kismet/systemlink-cli/releases/download/v3.16.2/slcli-macos-15-intel.tar.gz"
      sha256 "acaa1e09b068d7374c6d9e21b74afb07a5f6523c2a9d80000561935f1892ffe7"
    end

    on_arm do
      url "https://github.com/ni-kismet/systemlink-cli/releases/download/v3.16.2/slcli-macos.tar.gz"
      sha256 "bb32ef802e99c8626715bca9819208d269ee7ef2d354bdd3b5c449da17b65846"
    end
  end

  on_linux do
    url "https://github.com/ni-kismet/systemlink-cli/releases/download/v3.16.2/slcli-linux.tar.gz"
    sha256 "40dccb95eda0a253a9d1c6b91702581907af247c9d2190629b825c64bc5b28b7"
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"slcli"
  end

  test do
    system "#{bin}/slcli", "--help"
  end
end
