class Lql < Formula
  desc "Linear Query Language — CLI for Linear optimized for LLM consumption"
  homepage "https://frr.dev"
  version "1.9.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/frr149/lql/releases/download/v1.9.1/lql-aarch64-apple-darwin.tar.xz"
      sha256 "a436f87ab3f85c112783036b973971f446a2e5bf63afbd6fec2a3b52687418b5"
    end
    if Hardware::CPU.intel?
      url "https://github.com/frr149/lql/releases/download/v1.9.1/lql-x86_64-apple-darwin.tar.xz"
      sha256 "2f2d8d785a11b42f8f5f184138e5e6f466a9aea190df5c12d9fe49d6e14c245f"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/frr149/lql/releases/download/v1.9.1/lql-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "12523f9b43a2e123ef7ec491bd5d6e4d5fe14ed531a17a4fe169424ce06d3055"
    end
    if Hardware::CPU.intel?
      url "https://github.com/frr149/lql/releases/download/v1.9.1/lql-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "ef6089510cced4e185592b549065f06f9d1641af4a3e9a47bc8cdac711998315"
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
