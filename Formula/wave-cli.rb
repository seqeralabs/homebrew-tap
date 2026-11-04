# Generated with JReleaser 1.27.0 at 2026-11-04T16:07:26.490527898Z

class WaveCli < Formula
  desc "Wave CLI"
  homepage "https://github.com/seqeralabs/wave/tree/master/wave-cli"
  version "1.10.0"
  license "Apache-2.0"

  if OS.linux? && Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
    url "https://github.com/seqeralabs/wave/releases/download/cli-v1.10.0/wave-1.10.0-linux-arm64", :using => :nounzip
    sha256 "98c11fba8daf35267c4420082b59bf35f8d5f5feca7b662ab9b08531a5c86d60"

    def install
      bin.install "wave-1.10.0-linux-arm64" => "wave"
    end
  end
  if OS.linux? && Hardware::CPU.intel?
    url "https://github.com/seqeralabs/wave/releases/download/cli-v1.10.0/wave-1.10.0-linux-x86_64", :using => :nounzip
    sha256 "df45061faaa326dbe3fdccbdebf32ced6f52b36d19bd2a7751f0a2bdc34b64ad"

    def install
      bin.install "wave-1.10.0-linux-x86_64" => "wave"
    end
  end
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/seqeralabs/wave/releases/download/cli-v1.10.0/wave-1.10.0-macos-arm64", :using => :nounzip
    sha256 "300e98b7ced4287fa65de5bf8f4cee200b094ff91848c619db37ed3242010de9"

    def install
      bin.install "wave-1.10.0-macos-arm64" => "wave"
    end
  end
  if OS.mac? && Hardware::CPU.intel?
    url "https://github.com/seqeralabs/wave/releases/download/cli-v1.10.0/wave-1.10.0-macos-x86_64", :using => :nounzip
    sha256 "f6757ad9b0373f446c9e071b1362b7c6926da241423bee62825b229e23ef3d96"

    def install
      bin.install "wave-1.10.0-macos-x86_64" => "wave"
    end
  end


  test do
    output = shell_output("#{bin}/wave --version")
    assert_match "1.10.0", output
  end
end
