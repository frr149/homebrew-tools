class Abrevo < Formula
  desc "abrevo: a read-only Brevo (ex-Sendinblue) CLI for agents, with compact TOON output"
  homepage "https://frr.dev"
  version "0.1.3"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/frr149/abrevo/releases/download/v0.1.3/abrevo-aarch64-apple-darwin.tar.xz"
      sha256 "b4535e648cdba1fac1d568a4d889dc47b7da0ee641991a26541c14f0c05f766b"
    end
    if Hardware::CPU.intel?
      url "https://github.com/frr149/abrevo/releases/download/v0.1.3/abrevo-x86_64-apple-darwin.tar.xz"
      sha256 "6c8f5fc496cfeb75c3edcac1c60cc9d5222edd3bd20fbe2b9dd51d5baf8af9fa"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/frr149/abrevo/releases/download/v0.1.3/abrevo-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "a1e34ac39243ee95d98d1c92dd5c8fd96c775fd00788fe62136da3a1f6851fb6"
    end
    if Hardware::CPU.intel?
      url "https://github.com/frr149/abrevo/releases/download/v0.1.3/abrevo-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "5fa1f264d3656f4f1c609a718ff2ed667c3d6d7bc3189d3714d7621bbe061efb"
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
      bin.install "abrevo"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "abrevo"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "abrevo"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "abrevo"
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
