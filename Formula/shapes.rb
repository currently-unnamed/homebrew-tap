class Shapes < Formula
  desc "architecture diagrams, driven like vim — a terminal diagramming tool with an ontology under it"
  homepage "https://github.com/currently-unnamed/shapes"
  version "1.2.2"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/currently-unnamed/shapes/releases/download/v1.2.2/shapes-aarch64-apple-darwin.tar.xz"
      sha256 "0de39c5bd92a320af11606dc5613c386f8671c2c0e5120d3f7f88ca4b73fdb25"
    end
    if Hardware::CPU.intel?
      url "https://github.com/currently-unnamed/shapes/releases/download/v1.2.2/shapes-x86_64-apple-darwin.tar.xz"
      sha256 "b12bcd15b202eb4b02700d1acfd637af4eda80fd84e6c6486d4d29f93d89f510"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/currently-unnamed/shapes/releases/download/v1.2.2/shapes-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "f1ddf664421d661094d7056d6d1f65725132d1f126a9bb4d1da69d4cac901c18"
    end
    if Hardware::CPU.intel?
      url "https://github.com/currently-unnamed/shapes/releases/download/v1.2.2/shapes-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "e645aa2ecd13e2cfbebf636b0d3f72421f97d73ba35bd63c9fd4a9f4679705e4"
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
