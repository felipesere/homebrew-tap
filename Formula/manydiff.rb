class ManyDiff < Formula
  desc "A little GUI for resolving conflics with multiple sides"
  homepage "https://github.com/felipesere/manydiff"
  version "0.1.1"
  license ""

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/felipesere/manydiff/releases/download/v#{version}/manydiff-macos-aarch64.tar.gz"
      sha256 "f7ee2acc101b1c9151113f965838e78727d200f7bc5dc9b0585866015ca0ff0e"
    else
      url "https://github.com/felipesere/manydiff/releases/download/v#{version}/manydiff-macos-x86_64.tar.gz"
      sha256 "3acac154a5ec68f9a7e6b0918f3dea93dc9970747f2cfd81d09b4480e94e7090"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/felipesere/manydiff/releases/download/v#{version}/manydiff-linux-aarch64.tar.gz"
      sha256 "79002faa8fc633ad06c59d76cd05c0e9c6b5c0602de556a8b64023dd1d6cdfb6"
    else
      url "https://github.com/felipesere/manydiff/releases/download/v#{version}/manydiff-linux-x86_64.tar.gz"
      sha256 "728b2c9c1f985ca8b52dd6758ab1a5d92a67e41295cad63872a1cdf0be2850bd"
    end
  end

  def install
    bin.install "manydiff"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/manydiff --version 2>&1", 2)
  end
end
