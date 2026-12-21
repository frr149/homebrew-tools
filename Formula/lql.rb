class Lql < Formula
  desc "Linear Query Language — CLI for Linear optimized for LLM consumption"
  homepage "https://frr.dev"
  version "1.12.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/frr149/lql/releases/download/v1.12.0/lql-aarch64-apple-darwin.tar.xz"
      sha256 "fb049c6746b3897febbc78104d477131fd26429941b4bbf8fb6b0a6cd2a33be7"
    end
    if Hardware::CPU.intel?
      url "https://github.com/frr149/lql/releases/download/v1.12.0/lql-x86_64-apple-darwin.tar.xz"
      sha256 "fd19a73d9cf30872b5158da97b14860e03c6fdb29f1a8e10b827daf3c90b70e8"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/frr149/lql/releases/download/v1.12.0/lql-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "d1db60c67d4ae65640dc8b27387d4984abfacd07a5bb4fb69ed1cfa4f80c4bec"
    end
    if Hardware::CPU.intel?
      url "https://github.com/frr149/lql/releases/download/v1.12.0/lql-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "5ab6b87b02e21f623b2c6403b074a09d22d479b1d72053642f35affe3d16f08c"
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
