class Shapes < Formula
  desc "architecture diagrams, driven like vim — a terminal diagramming tool with an ontology under it"
  homepage "https://github.com/currently-unnamed/shapes"
  version "1.28.3"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/currently-unnamed/shapes/releases/download/v1.28.3/shapes-aarch64-apple-darwin.tar.xz"
      sha256 "22326876052b04490fb024d4eb453862c42e325b1388188357e9f64590ef6c6d"
    end
    if Hardware::CPU.intel?
      url "https://github.com/currently-unnamed/shapes/releases/download/v1.28.3/shapes-x86_64-apple-darwin.tar.xz"
      sha256 "e578606b214faa1892239f10b8adf73ccccab4099c6f008a947d3be4015100b0"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/currently-unnamed/shapes/releases/download/v1.28.3/shapes-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "54d1c643a241401875fb78714bf32076477f74340cb999ce9b6b0d73c867917e"
    end
    if Hardware::CPU.intel?
      url "https://github.com/currently-unnamed/shapes/releases/download/v1.28.3/shapes-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "fd22348b119b44de30eb00f7561ede07591923223fd03230cb9503ad686f400c"
    end
  end
  license "GPL-3.0-only"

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
