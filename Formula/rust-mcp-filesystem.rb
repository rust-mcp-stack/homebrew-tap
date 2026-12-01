class RustMcpFilesystem < Formula
  desc "Blazing-fast, asynchronous MCP server for seamless filesystem operations."
  homepage "https://github.com/rust-mcp-stack/rust-mcp-filesystem"
  version "0.5.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/rust-mcp-stack/rust-mcp-filesystem/releases/download/v0.5.0/rust-mcp-filesystem-aarch64-apple-darwin.tar.gz"
      sha256 "5505e19f8b70ed58c7f2c84f5f91e54c5246eb419bdb1c9010eb609f6c547ace"
    end
    if Hardware::CPU.intel?
      url "https://github.com/rust-mcp-stack/rust-mcp-filesystem/releases/download/v0.5.0/rust-mcp-filesystem-x86_64-apple-darwin.tar.gz"
      sha256 "ec07838fc28660ebaa6669c84e28f897281301f88f099ced6b7d93cdd1a4b3ef"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/rust-mcp-stack/rust-mcp-filesystem/releases/download/v0.5.0/rust-mcp-filesystem-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9f2b775cd13e7d172d0c7d6306fab3d35958462d1e9bb17c6b5c96c3df49eb43"
    end
    if Hardware::CPU.intel?
      url "https://github.com/rust-mcp-stack/rust-mcp-filesystem/releases/download/v0.5.0/rust-mcp-filesystem-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "cd206c97619187b6736d262490fdfdbf0dd90c13db728db0be5e5ded0768cd65"
    end
  end
  license "MIT"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":      {},
    "aarch64-unknown-linux-gnu": {},
    "x86_64-apple-darwin":       {},
    "x86_64-pc-windows-gnu":     {},
    "x86_64-unknown-linux-gnu":  {},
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
      bin.install "rust-mcp-filesystem"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "rust-mcp-filesystem"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "rust-mcp-filesystem"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "rust-mcp-filesystem"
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
