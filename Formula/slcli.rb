class Slcli < Formula
  desc "SystemLink Integrator CLI: Manage SystemLink test plan templates and workflows"
  homepage "https://github.com/ni-kismet/systemlink-cli"
  version "3.10.0"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/ni-kismet/systemlink-cli/releases/download/v3.10.0/slcli-macos-15-intel.tar.gz"
      sha256 "2b76e11215b386ee702d7398ce71f9c9f26ff7387e16a093b825fc2136e8252a"
    end

    on_arm do
      url "https://github.com/ni-kismet/systemlink-cli/releases/download/v3.10.0/slcli-macos.tar.gz"
      sha256 "932e96cff5a05a4770cca173d470c8e996224e3f107c5f42f3ebf809ac873b03"
    end
  end

  on_linux do
    url "https://github.com/ni-kismet/systemlink-cli/releases/download/v3.10.0/slcli-linux.tar.gz"
    sha256 "c9f86507ae3a18fbf7269ec19d3aa96d324ebb29cb4038cfdcd5e22708ede1df"
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"slcli"
  end

  test do
    system "#{bin}/slcli", "--help"
  end
end
