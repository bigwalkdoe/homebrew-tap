class Treecut < Formula
  desc "Local-first AST, SQLite-cached, and Git-diff context slicer for AI coding agents"
  homepage "https://github.com/bigwalkdoe/treecut"
  version "0.4.7"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/bigwalkdoe/treecut/releases/download/v0.4.7/treecut-aarch64-apple-darwin.tar.xz"
      sha256 "c29d32464c12e1aedc2664d0733354b6beea8e307763b682f581c24d7ef65b27"
    end
    if Hardware::CPU.intel?
      url "https://github.com/bigwalkdoe/treecut/releases/download/v0.4.7/treecut-x86_64-apple-darwin.tar.xz"
      sha256 "ccee464c88af4e116249aacf60375389536f2e5e48a2401a12bd7cad46689285"
    end
  end
  if OS.linux? && Hardware::CPU.intel?
    url "https://github.com/bigwalkdoe/treecut/releases/download/v0.4.7/treecut-x86_64-unknown-linux-gnu.tar.xz"
    sha256 "6f09855d0acbe3475a811e5e9fbd7c51179f6b8ec80160c5e63417757283dcb7"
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
