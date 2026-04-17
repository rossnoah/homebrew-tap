class Cburn < Formula
  desc "A fast Rust rewrite of codeburn - ai token usage analysis with a TUI."
  homepage "https://github.com/rossnoah/codeburn-rs"
  version "0.1.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/rossnoah/codeburn-rs/releases/download/v0.1.0/cburn-aarch64-apple-darwin.tar.xz"
      sha256 "99308f372be27801128381677732060ccbf1414a681398a8b14ba432358e645e"
    end
    if Hardware::CPU.intel?
      url "https://github.com/rossnoah/codeburn-rs/releases/download/v0.1.0/cburn-x86_64-apple-darwin.tar.xz"
      sha256 "e696d4c2fa81d77cc7d7a6bba38f37ae5d8a9904cbd12adde990954a9d1809b3"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/rossnoah/codeburn-rs/releases/download/v0.1.0/cburn-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "190b1a9b6837edc7dcfbad32e253a80983bdfe39cf43cbb69941ede914677d7b"
    end
    if Hardware::CPU.intel?
      url "https://github.com/rossnoah/codeburn-rs/releases/download/v0.1.0/cburn-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "e215c8e866222179cada1fd14c6125f911b823e62805437202fc3871d06bef09"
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
    bin.install "cburn" if OS.mac? && Hardware::CPU.arm?
    bin.install "cburn" if OS.mac? && Hardware::CPU.intel?
    bin.install "cburn" if OS.linux? && Hardware::CPU.arm?
    bin.install "cburn" if OS.linux? && Hardware::CPU.intel?

    install_binary_aliases!

    # Homebrew will automatically install these, so we don't need to do that
    doc_files = Dir["README.*", "readme.*", "LICENSE", "LICENSE.*", "CHANGELOG.*"]
    leftover_contents = Dir["*"] - doc_files

    # Install any leftover files in pkgshare; these are probably config or
    # sample files.
    pkgshare.install(*leftover_contents) unless leftover_contents.empty?
  end
end
