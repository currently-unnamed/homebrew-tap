class Shapes < Formula
  desc "architecture diagrams, driven like vim — a terminal diagramming tool with an ontology under it"
  homepage "https://github.com/currently-unnamed/shapes"
  version "1.14.3"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/currently-unnamed/shapes/releases/download/v1.14.3/shapes-aarch64-apple-darwin.tar.xz"
      sha256 "2591906506c298ca7bd91a454ab9e75472be88ea3ba4747182a2c709012aa07c"
    end
    if Hardware::CPU.intel?
      url "https://github.com/currently-unnamed/shapes/releases/download/v1.14.3/shapes-x86_64-apple-darwin.tar.xz"
      sha256 "9bb8d0da83c0556a03ff1795e442d15ab8bac54defcb6e4b359a4ff83f229652"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/currently-unnamed/shapes/releases/download/v1.14.3/shapes-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "bb770c78f7ea37a92574379ef34553a2e26f46d38f12613854573613e0e15ee5"
    end
    if Hardware::CPU.intel?
      url "https://github.com/currently-unnamed/shapes/releases/download/v1.14.3/shapes-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "c82aac7b83bd2706f5ffa606cd48c7ea594aed008c9b57b072614eb83b05b9d2"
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
