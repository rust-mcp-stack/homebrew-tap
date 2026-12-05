class RustMcpFilesystem < Formula
  desc "Blazing-fast, asynchronous MCP server for seamless filesystem operations."
  homepage "https://github.com/rust-mcp-stack/rust-mcp-filesystem"
  version "0.5.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/rust-mcp-stack/rust-mcp-filesystem/releases/download/v0.5.1/rust-mcp-filesystem-aarch64-apple-darwin.tar.gz"
      sha256 "fc663ef7625d8cb08692d3692db5ac6cdd1b65b961029b481defd3838b96bbfa"
    end
    if Hardware::CPU.intel?
      url "https://github.com/rust-mcp-stack/rust-mcp-filesystem/releases/download/v0.5.1/rust-mcp-filesystem-x86_64-apple-darwin.tar.gz"
      sha256 "cb8fc5cf30270f12a32b0ebbe91ad9cf59d5fd281778aa94b5726ecba38821ae"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/rust-mcp-stack/rust-mcp-filesystem/releases/download/v0.5.1/rust-mcp-filesystem-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b7a4bd7668231f5b3c4cb79229f42a47019b1d9805e855a37c5cdbb1478f5009"
    end
    if Hardware::CPU.intel?
      url "https://github.com/rust-mcp-stack/rust-mcp-filesystem/releases/download/v0.5.1/rust-mcp-filesystem-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "db4c38a842e44897ea430ec8ead989c608c2a50e81425d12428da0318f9d2f0b"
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
