class Manydiff < Formula
  desc "Little GUI for resolving conflics with multiple sides"
  homepage "https://github.com/felipesere/manydiff"
  version "0.1.2"
  license ""

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/felipesere/manydiff/releases/download/v#{version}/manydiff-macos-aarch64.tar.gz"
      sha256 "962afcac329523013d18bbfbdb4a15f7ff52bb39a95f02eed0b7ab89cc8dc0d6"
    else
      url "https://github.com/felipesere/manydiff/releases/download/v#{version}/manydiff-macos-x86_64.tar.gz"
      sha256 "e04349e73e54764bc6a3639fdae0fe8e409455157c8de716b52371496e936b66"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/felipesere/manydiff/releases/download/v#{version}/manydiff-linux-aarch64.tar.gz"
      sha256 "4de76438eba9cb7af123aaa3caf6e123a68f0751682f28a0c15d0d411ec10f01"
    else
      url "https://github.com/felipesere/manydiff/releases/download/v#{version}/manydiff-linux-x86_64.tar.gz"
      sha256 "a6885e87dd87570c0cc4079d5a2ef68a1bb067896143b3fe6f100afe350081e0"
    end
  end

  def install
    bin.install "manydiff"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/manydiff --version 2>&1", 2)
  end
end
