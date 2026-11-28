class Lql < Formula
  desc "Linear Query Language — CLI for Linear optimized for LLM consumption"
  homepage "https://frr.dev"
  version "1.10.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/frr149/lql/releases/download/v1.10.1/lql-aarch64-apple-darwin.tar.xz"
      sha256 "530da17adcd6225eac9f0369e5562735d465876dcc2cf82cace8af21e6b065c8"
    end
    if Hardware::CPU.intel?
      url "https://github.com/frr149/lql/releases/download/v1.10.1/lql-x86_64-apple-darwin.tar.xz"
      sha256 "6c2952fed133f704bf79429fa81d1e90c6376f4d04e45b0c87e51597174229f8"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/frr149/lql/releases/download/v1.10.1/lql-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "aac84486462847d516e874f45e00a905c85f5589005cf34df1618604f5272ae5"
    end
    if Hardware::CPU.intel?
      url "https://github.com/frr149/lql/releases/download/v1.10.1/lql-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "ec34e15e44e780fec456f3cc7455126bbd865a8ed6fc4ec8f5a0fed286cbc30d"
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
