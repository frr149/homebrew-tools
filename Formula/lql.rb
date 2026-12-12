class Lql < Formula
  desc "Linear Query Language — CLI for Linear optimized for LLM consumption"
  homepage "https://frr.dev"
  version "1.11.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/frr149/lql/releases/download/v1.11.1/lql-aarch64-apple-darwin.tar.xz"
      sha256 "0c0004617eda88e6cb493903ca6f640659661c2bc75c5f8e3a4302831a1a394d"
    end
    if Hardware::CPU.intel?
      url "https://github.com/frr149/lql/releases/download/v1.11.1/lql-x86_64-apple-darwin.tar.xz"
      sha256 "db9d7d1a0eab1788dda350bc8e0085ba49b40117f10c85850687f71561181e7b"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/frr149/lql/releases/download/v1.11.1/lql-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "8c3b6184c214241746691e5fac7084c24a40d426838ec7cc8ce7d989f2d55927"
    end
    if Hardware::CPU.intel?
      url "https://github.com/frr149/lql/releases/download/v1.11.1/lql-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "5379f1750ecec47b6b48d6ece1347bd4f2f04ed66146f0ea493f5191e17b2940"
    end
  end
  license "MIT"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":              {},
    "aarch64-unknown-linux-gnu":         {},
    "x86_64-apple-darwin":               {},
    "x86_64-pc-windows-gnu":             {},
    "x86_64-unknown-linux-gnu":          {},
    "x86_64-unknown-linux-musl-dynamic": {},
    "x86_64-unknown-linux-musl-static":  {},
  }.freeze

  def target_triple
    cpu = Hardware::CPU.arm? ? "aarch64" : "x86_64"
    os = OS.mac? ? "apple-darwin" : "unknown-linux-gnu"

    "#{cpu}-#{os}"
  end

  def install_binary_aliases!
    BINARY_ALIASES[target_triple.to_sym].each do |source, dests|
      dests.each do |dest|
        bin.install_symlink bin/source.to_s => dest
      end
    end
  end

  def install
    if OS.mac? && Hardware::CPU.arm?
      bin.install "lql"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "lql"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "lql"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "lql"
    end

    install_binary_aliases!

    # Homebrew will automatically install these, so we don't need to do that
    doc_files = Dir["README.*", "readme.*", "LICENSE", "LICENSE.*", "CHANGELOG.*"]
    leftover_contents = Dir["*"] - doc_files

    # Install any leftover files in pkgshare; these are probably config or
    # sample files.
    pkgshare.install(*leftover_contents) unless leftover_contents.empty?
  end
end
