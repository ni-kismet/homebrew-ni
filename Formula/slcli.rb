class Slcli < Formula
  desc "SystemLink Integrator CLI: Manage SystemLink test plan templates and workflows"
  homepage "https://github.com/ni-kismet/systemlink-cli"
  version "3.9.0"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/ni-kismet/systemlink-cli/releases/download/v3.9.0/slcli-macos-15-intel.tar.gz"
      sha256 "dc9fa505ebb34d024da5a42fc3c5e91891ecc5b2479f196a8059bf2420e03658"
    end

    on_arm do
      url "https://github.com/ni-kismet/systemlink-cli/releases/download/v3.9.0/slcli-macos.tar.gz"
      sha256 "78ed01d350f5d11a50eab1d00a376acd0bae7525f24a2bb8ade0fd861fd1b07c"
    end
  end

  on_linux do
    url "https://github.com/ni-kismet/systemlink-cli/releases/download/v3.9.0/slcli-linux.tar.gz"
    sha256 "634e0294fb9f8038a29ba87b8d0d0e9af149a2ee6d72b59d57dc7440b80aa3ca"
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"slcli"
  end

  test do
    system "#{bin}/slcli", "--help"
  end
end
