class Abrevo < Formula
  desc "abrevo: a read-only Brevo (ex-Sendinblue) CLI for agents, with compact TOON output"
  homepage "https://frr.dev"
  version "0.1.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/frr149/abrevo/releases/download/v0.1.0/abrevo-aarch64-apple-darwin.tar.xz"
      sha256 "80c16f35753328db8efd91aa972dfb54d189e4498b8d35ac4039e211a02c8045"
    end
    if Hardware::CPU.intel?
      url "https://github.com/frr149/abrevo/releases/download/v0.1.0/abrevo-x86_64-apple-darwin.tar.xz"
      sha256 "b9ea1496c904746429b8ad40344e8bf4495a8373c5515f3de1af21714bb81df1"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/frr149/abrevo/releases/download/v0.1.0/abrevo-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "dca71a2de9d7f958adfc9792f27872e2d3ec99226ab10f1ea6633ac80c6c6145"
    end
    if Hardware::CPU.intel?
      url "https://github.com/frr149/abrevo/releases/download/v0.1.0/abrevo-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "9f4e505c7d129ca2fcfb8a88133497c15ce82523ab2b6935ce9eec166e59cf6b"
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
