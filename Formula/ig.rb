class Ig < Formula
  desc "Architecture map of a codebase, checked against the architecture you intend"
  homepage "https://github.com/mrzdevcore/intent-graph"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/mrzdevcore/intent-graph/releases/download/v0.1.4/ig-0.1.4-aarch64-apple-darwin.tar.gz"
      sha256 "b2e70b7fc5479b0be2dac1dbecdcf6c7beb02f45d15aef223ad7633cf342346b"
    end
    on_intel do
      url "https://github.com/mrzdevcore/intent-graph/releases/download/v0.1.4/ig-0.1.4-x86_64-apple-darwin.tar.gz"
      sha256 "f30f228645099314dee0cec16be14601479bc026c16a97a0b543b4efeef8756d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mrzdevcore/intent-graph/releases/download/v0.1.4/ig-0.1.4-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "813226314d356e6e9d042f6307f12674abfd393f3817ac6b93817c0f274af1cb"
    end
    on_intel do
      url "https://github.com/mrzdevcore/intent-graph/releases/download/v0.1.4/ig-0.1.4-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ac5ff2dfd130528f146c7f45ad805d8355ba3915a05e467a9b1a6b92ee480faa"
    end
  end

  def install
    bin.install "ig"
    man5.install "ig-map.5" if File.exist?("ig-map.5")
    generate_completions_from_executable(bin/"ig", "completions")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ig --version")
  end
end
