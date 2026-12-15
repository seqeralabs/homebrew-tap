# Generated with JReleaser 1.27.0 at 2026-12-15T16:19:00.529947177Z

class Tw < Formula
  desc "Tower CLI"
  homepage "https://github.com/seqeralabs/tower-cli"
  version "0.44.0"
  license "MPL-2.0"

  if OS.linux? && Hardware::CPU.intel?
    url "https://github.com/seqeralabs/tower-cli/releases/download/v0.44.0/tw-linux-x86_64", :using => :nounzip
    sha256 "979bd437ca348589820ad48f4687a013bbd8bf156ca3b2ca62c21e5169aaa5cc"

    def install
      bin.install "tw-linux-x86_64" => "tw"
    end
  end
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/seqeralabs/tower-cli/releases/download/v0.44.0/tw-osx-arm64", :using => :nounzip
    sha256 "5f8599c53e17f388f3e76b516328e993caf8d6e2aa7d8d28e06f958327929714"

    def install
      bin.install "tw-osx-arm64" => "tw"
    end
  end
  if OS.mac? && Hardware::CPU.intel?
    url "https://github.com/seqeralabs/tower-cli/releases/download/v0.44.0/tw-osx-x86_64", :using => :nounzip
    sha256 "1d3e22fdc1af2077c8b8d4a6b34d08e64171fddf007c234c6332822793206b69"

    def install
      bin.install "tw-osx-x86_64" => "tw"
    end
  end


  test do
    output = shell_output("#{bin}/tw --version")
    assert_match "0.44.0", output
  end
end
