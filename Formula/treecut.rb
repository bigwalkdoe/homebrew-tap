class Treecut < Formula
  desc "Local-first AST, SQLite-cached, and Git-diff context slicer for AI coding agents"
  homepage "https://github.com/bigwalkdoe/treecut"
  version "0.4.6"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/bigwalkdoe/treecut/releases/download/v0.4.6/treecut-aarch64-apple-darwin.tar.xz"
      sha256 "159c408f222aabb53feaca5d671333d534fa41e20a69c14fe41d14c31d6819ff"
    end
    if Hardware::CPU.intel?
      url "https://github.com/bigwalkdoe/treecut/releases/download/v0.4.6/treecut-x86_64-apple-darwin.tar.xz"
      sha256 "e8b7390ee7200ba14c50052499fdb4cc125257e131b5e41869282e983c885162"
    end
  end
  if OS.linux? && Hardware::CPU.intel?
    url "https://github.com/bigwalkdoe/treecut/releases/download/v0.4.6/treecut-x86_64-unknown-linux-gnu.tar.xz"
    sha256 "952667cff7240788ee250bd857f7f01571d2b5eea7b229e39ed3155da73001b5"
  end
  license any_of: ["MIT", "Apache-2.0"]

  BINARY_ALIASES = {
    "aarch64-apple-darwin":     {},
    "x86_64-apple-darwin":      {},
    "x86_64-pc-windows-gnu":    {},
    "x86_64-unknown-linux-gnu": {},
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
      bin.install "treecut"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "treecut"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "treecut"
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
