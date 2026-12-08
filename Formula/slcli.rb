class Slcli < Formula
  desc "SystemLink Integrator CLI: Manage SystemLink test plan templates and workflows"
  homepage "https://github.com/ni-kismet/systemlink-cli"
  version "3.11.0"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/ni-kismet/systemlink-cli/releases/download/v3.11.0/slcli-macos-15-intel.tar.gz"
      sha256 "d75068e08da441da8bdd146061478047b0d61601bb3025801b7d40b908ed4229"
    end

    on_arm do
      url "https://github.com/ni-kismet/systemlink-cli/releases/download/v3.11.0/slcli-macos.tar.gz"
      sha256 "05f89de3f7d1ec416695c2e15a40316c3a800159bd7d1a465bcc362239b3a89b"
    end
  end

  on_linux do
    url "https://github.com/ni-kismet/systemlink-cli/releases/download/v3.11.0/slcli-linux.tar.gz"
    sha256 "246678722d6d45912531db731f1fac46dc5728bfe83a5066d33995c59badb744"
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"slcli"
  end

  test do
    system "#{bin}/slcli", "--help"
  end
end
