class Lql < Formula
  desc "Linear Query Language — CLI for Linear optimized for LLM consumption"
  homepage "https://frr.dev"
  version "1.9.2"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/frr149/lql/releases/download/v1.9.2/lql-aarch64-apple-darwin.tar.xz"
      sha256 "32dca7cda662735fa8802112fc63fafceb1c68637f4c19dd8403e74cf1d16b78"
    end
    if Hardware::CPU.intel?
      url "https://github.com/frr149/lql/releases/download/v1.9.2/lql-x86_64-apple-darwin.tar.xz"
      sha256 "03d4078999ec9f7b8cdb3512f50cb33ff048421fa5db3828a1f58d1c89870a32"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/frr149/lql/releases/download/v1.9.2/lql-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "b8b500ae8ede09d8a9f8d44dc4f16469e7f066c16e3b3a82ee4ced806b9d4aa0"
    end
    if Hardware::CPU.intel?
      url "https://github.com/frr149/lql/releases/download/v1.9.2/lql-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "8a708199ee37b20254d7ce80e4b78febccd9ed312202c5ce194c07837f04640a"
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
