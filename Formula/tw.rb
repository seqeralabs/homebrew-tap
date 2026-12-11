# Generated with JReleaser 1.27.0 at 2026-12-08T13:00:32.082046355Z

class Tw < Formula
  desc "Tower CLI"
  homepage "https://github.com/seqeralabs/tower-cli"
  version "0.43.1"
  license "MPL-2.0"

  if OS.linux? && Hardware::CPU.intel?
    url "https://github.com/seqeralabs/tower-cli/releases/download/v0.43.1/tw-linux-x86_64", :using => :nounzip
    sha256 "ed4425cf0a572a3361038183d8e14f7f07fb3f3abeb7c124603ae83e0dbc3d0a"

    def install
      bin.install "tw-linux-x86_64" => "tw"
    end
  end
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/seqeralabs/tower-cli/releases/download/v0.43.1/tw-osx-arm64", :using => :nounzip
    sha256 "068deff80291ca0a7b09861878d18a9896f738d8728b5c8ca0a69ad8769cc14b"

    def install
      bin.install "tw-osx-arm64" => "tw"
    end
  end
  if OS.mac? && Hardware::CPU.intel?
    url "https://github.com/seqeralabs/tower-cli/releases/download/v0.43.1/tw-osx-x86_64", :using => :nounzip
    sha256 "e07a52405ce1b58e81401fd01dda0fdbf20c39d94c9e26928a72531e317725ac"

    def install
      bin.install "tw-osx-x86_64" => "tw"
    end
  end


  test do
    output = shell_output("#{bin}/tw --version")
    assert_match "0.43.1", output
  end
end
