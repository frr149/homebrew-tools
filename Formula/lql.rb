class Lql < Formula
  desc "Linear Query Language — CLI for Linear optimized for LLM consumption"
  homepage "https://frr.dev"
  version "1.10.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/frr149/lql/releases/download/v1.10.0/lql-aarch64-apple-darwin.tar.xz"
      sha256 "b405f30562aea94b531fe8a6f2fe33fe9eb716505d8d477a5757012c1cbeb54b"
    end
    if Hardware::CPU.intel?
      url "https://github.com/frr149/lql/releases/download/v1.10.0/lql-x86_64-apple-darwin.tar.xz"
      sha256 "530f24961119abe6f4388a8a80f829ec1f460956f3564f20b64d58dd7f8bb6b4"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/frr149/lql/releases/download/v1.10.0/lql-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "0dfcbad884fbdb7582b1db11b45c1142f93ea5ed570e81c07224dc70ebb303e1"
    end
    if Hardware::CPU.intel?
      url "https://github.com/frr149/lql/releases/download/v1.10.0/lql-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "5e812ad1da22bbff2fc471366c86fe16248ddec2f7a93e5ef6847316c503e371"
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
