class Lql < Formula
  desc "Linear Query Language — CLI for Linear optimized for LLM consumption"
  homepage "https://frr.dev"
  version "1.11.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/frr149/lql/releases/download/v1.11.0/lql-aarch64-apple-darwin.tar.xz"
      sha256 "2e414267bbde41ecb88d87ffb8213f2cb76bfde6c708bcdf1735ade613efec8d"
    end
    if Hardware::CPU.intel?
      url "https://github.com/frr149/lql/releases/download/v1.11.0/lql-x86_64-apple-darwin.tar.xz"
      sha256 "5d55b6d8997c2baad0604bc99e7a4549f83a342f5060a915a4e66137437c284a"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/frr149/lql/releases/download/v1.11.0/lql-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "0c93b2d2612bac587c5b79a3a37dcd1ece731b20cc29de8925ce1c5aa5f3b581"
    end
    if Hardware::CPU.intel?
      url "https://github.com/frr149/lql/releases/download/v1.11.0/lql-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "f3dd8a67c7b21ad4b8c718dc57001b63a73953cb08fa228f831349a92c9f1e03"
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
