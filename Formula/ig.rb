class Ig < Formula
  desc "Architecture map of a codebase, checked against the architecture you intend"
  homepage "https://github.com/mrzdevcore/intent-graph"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/mrzdevcore/intent-graph/releases/download/v0.1.3/ig-0.1.3-aarch64-apple-darwin.tar.gz"
      sha256 "2503fa54aae9d938a930feaa0273f62d8f858ab4d9abfe601786b12dd67bed99"
    end
    on_intel do
      url "https://github.com/mrzdevcore/intent-graph/releases/download/v0.1.3/ig-0.1.3-x86_64-apple-darwin.tar.gz"
      sha256 "4e59362213820c69532ba374fefd2466680f33d14a60688fa729046310f8b315"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mrzdevcore/intent-graph/releases/download/v0.1.3/ig-0.1.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "783b69b5fda4aceef70453c093dff7eb64fab7d6fca1bdb42e721bbbc88e05fc"
    end
    on_intel do
      url "https://github.com/mrzdevcore/intent-graph/releases/download/v0.1.3/ig-0.1.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4673a42bedea9156d415ac00759cee15423a27f52a9932fa551b37e20f8dcc08"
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
