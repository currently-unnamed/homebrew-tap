class Shapes < Formula
  desc "architecture diagrams, driven like vim — a terminal diagramming tool with an ontology under it"
  homepage "https://github.com/currently-unnamed/shapes"
  version "1.14.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/currently-unnamed/shapes/releases/download/v1.14.0/shapes-aarch64-apple-darwin.tar.xz"
      sha256 "7571019e6f133d9a3869f4ce1ae7c0a0f95451f8f61fb1bd09fb144e4512e4fd"
    end
    if Hardware::CPU.intel?
      url "https://github.com/currently-unnamed/shapes/releases/download/v1.14.0/shapes-x86_64-apple-darwin.tar.xz"
      sha256 "52dd542331684d7ecb9e566652d4f27768cd57861e36f3eebe4c8c36c7c97e07"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/currently-unnamed/shapes/releases/download/v1.14.0/shapes-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "30cf9bbbfe54da058a31b5183c923937b5ddab6e0dcb3c0e491517c8a79b4efc"
    end
    if Hardware::CPU.intel?
      url "https://github.com/currently-unnamed/shapes/releases/download/v1.14.0/shapes-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "7374314a725690c29ef73d559c09520d34888aabf9a4b8122fb8fd66f72b10ae"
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
