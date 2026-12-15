class Slcli < Formula
  desc "SystemLink Integrator CLI: Manage SystemLink test plan templates and workflows"
  homepage "https://github.com/ni-kismet/systemlink-cli"
  version "3.18.2"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/ni-kismet/systemlink-cli/releases/download/v3.18.2/slcli-macos-15-intel.tar.gz"
      sha256 "492412457c349dd88f9f43d7d87558c1233244eed2598b64677d7d5aa059ff3b"
    end

    on_arm do
      url "https://github.com/ni-kismet/systemlink-cli/releases/download/v3.18.2/slcli-macos.tar.gz"
      sha256 "8d3bf9446b51fdf727b30511ab73e8779fa374f12a7f648089a6c4587a8a7926"
    end
  end

  on_linux do
    url "https://github.com/ni-kismet/systemlink-cli/releases/download/v3.18.2/slcli-linux.tar.gz"
    sha256 "ae657b21cc433fb6677d38aad7fe2e89abce22a93752ae78e8aec1def6049d51"
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"slcli"
  end

  test do
    system "#{bin}/slcli", "--help"
  end
end
