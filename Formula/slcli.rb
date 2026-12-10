class Slcli < Formula
  desc "SystemLink Integrator CLI: Manage SystemLink test plan templates and workflows"
  homepage "https://github.com/ni-kismet/systemlink-cli"
  version "3.13.2"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/ni-kismet/systemlink-cli/releases/download/v3.13.2/slcli-macos-15-intel.tar.gz"
      sha256 "12f4484295cbc47da22222ffc0c115a9a69a1264e49f3779aed7f39cfbf543e6"
    end

    on_arm do
      url "https://github.com/ni-kismet/systemlink-cli/releases/download/v3.13.2/slcli-macos.tar.gz"
      sha256 "a55fc0d658fcd51497f8e82d759bd214559ad4fc404e56d1335dac15b7b9ee25"
    end
  end

  on_linux do
    url "https://github.com/ni-kismet/systemlink-cli/releases/download/v3.13.2/slcli-linux.tar.gz"
    sha256 "d56435e33d70c05f7aaca48f9ea3d94b8531f4537d59f58fa6412f7b2411321a"
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"slcli"
  end

  test do
    system "#{bin}/slcli", "--help"
  end
end
