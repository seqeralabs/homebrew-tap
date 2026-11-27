# Generated with JReleaser 1.27.0 at 2026-11-27T15:31:07.437909917Z

class Tw < Formula
  desc "Tower CLI"
  homepage "https://github.com/seqeralabs/tower-cli"
  version "0.43.0"
  license "MPL-2.0"

  if OS.linux? && Hardware::CPU.intel?
    url "https://github.com/seqeralabs/tower-cli/releases/download/v0.43.0/tw-linux-x86_64", :using => :nounzip
    sha256 "eb2b58e2fffa7a944f148887ac4720901b8352a4e2d6712b6c79c890832c71ff"

    def install
      bin.install "tw-linux-x86_64" => "tw"
    end
  end
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/seqeralabs/tower-cli/releases/download/v0.43.0/tw-osx-arm64", :using => :nounzip
    sha256 "0c973a99867989d2af5573e064e1d25d2adb7db8ef2cc16edeb50adc9c88060a"

    def install
      bin.install "tw-osx-arm64" => "tw"
    end
  end
  if OS.mac? && Hardware::CPU.intel?
    url "https://github.com/seqeralabs/tower-cli/releases/download/v0.43.0/tw-osx-x86_64", :using => :nounzip
    sha256 "c7bb297687de06c1a9db29652b78fbf26c802bee151f06a1994241405b3335af"

    def install
      bin.install "tw-osx-x86_64" => "tw"
    end
  end


  test do
    output = shell_output("#{bin}/tw --version")
    assert_match "0.43.0", output
  end
end
