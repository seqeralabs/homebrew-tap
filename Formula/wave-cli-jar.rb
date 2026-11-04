# Generated with JReleaser 1.27.0 at 2026-11-04T16:07:26.490527898Z

class WaveCliJar < Formula
  desc "Wave CLI"
  homepage "https://github.com/seqeralabs/wave/tree/master/wave-cli"
  url "https://github.com/seqeralabs/wave/releases/download/cli-v1.10.0/wave-1.10.0.jar", :using => :nounzip
  version "1.10.0"
  sha256 "2d13905aefdf5a3496ff5ba66624f1d2195f2e3b14ed1bab3caf228b0c407162"
  license "Apache-2.0"

  depends_on "openjdk@21"

  def install
    libexec.install "wave-1.10.0.jar"

    bin.mkpath
    File.open("#{bin}/wave-cli-jar", "w") do |f|
      f.write <<~EOS
        #!/bin/bash
        export JAVA_HOME="#{Language::Java.overridable_java_home_env(nil)[:JAVA_HOME]}"
        exec "${JAVA_HOME}/bin/java" -jar #{libexec}/wave-1.10.0.jar "$@"
      EOS
    end
  end

  test do
    output = shell_output("#{bin}/wave-cli-jar --version")
    assert_match "1.10.0", output
  end
end
