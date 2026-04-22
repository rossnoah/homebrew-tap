class Cburn < Formula
  desc "A fast Rust rewrite of codeburn - ai token usage analysis with a TUI."
  homepage "https://github.com/rossnoah/codeburn-rs"
  version "0.1.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/rossnoah/codeburn-rs/releases/download/v0.1.1/cburn-aarch64-apple-darwin.tar.xz"
      sha256 "9d542a0c73290dcac8c9ee48330ad9980cecafdca478867d41a64869f35ae207"
    end
    if Hardware::CPU.intel?
      url "https://github.com/rossnoah/codeburn-rs/releases/download/v0.1.1/cburn-x86_64-apple-darwin.tar.xz"
      sha256 "90d43b44a0d6242775436316cd99e76123adc7895f59276077315d06711c4893"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/rossnoah/codeburn-rs/releases/download/v0.1.1/cburn-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "415c42807bf7a3e9065a978d74d71d9feee639a3f2c418b0c00451fdb05047e4"
    end
    if Hardware::CPU.intel?
      url "https://github.com/rossnoah/codeburn-rs/releases/download/v0.1.1/cburn-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "36b8c10177a62958f523ee8e237f8c1c562f70537f94efe9140eb326344b5a60"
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
