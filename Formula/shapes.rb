class Shapes < Formula
  desc "architecture diagrams, driven like vim — a terminal diagramming tool with an ontology under it"
  homepage "https://github.com/currently-unnamed/shapes"
  version "1.2.6"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/currently-unnamed/shapes/releases/download/v1.2.6/shapes-aarch64-apple-darwin.tar.xz"
      sha256 "dea98d302a3b95c121bdc20b893f114e105cee52c70cab1fcf09923080717a8f"
    end
    if Hardware::CPU.intel?
      url "https://github.com/currently-unnamed/shapes/releases/download/v1.2.6/shapes-x86_64-apple-darwin.tar.xz"
      sha256 "0cdf070885d3fe99d1f6ed8a87fdf787ed8f3fb18fc55ae4fe52a54188fe9e78"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/currently-unnamed/shapes/releases/download/v1.2.6/shapes-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "83578bb6dfcf59d728d769d04c7765a1991956bfc54a6fd2f52274c48cef1a4b"
    end
    if Hardware::CPU.intel?
      url "https://github.com/currently-unnamed/shapes/releases/download/v1.2.6/shapes-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "89f39c7cbe70c6ec2183e43e1311ede07a60ed8c44a101f3b10e277a25329c4f"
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
      bin.install "shapes"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "shapes"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "shapes"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "shapes"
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
