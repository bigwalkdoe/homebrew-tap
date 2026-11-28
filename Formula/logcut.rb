class Logcut < Formula
  desc "Local-first stacktrace, runtime log & compiler error slicing for AI coding agents"
  homepage "https://github.com/bigwalkdoe/logcut"
  version "0.3.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/bigwalkdoe/logcut/releases/download/v0.3.0/logcut-aarch64-apple-darwin.tar.gz"
      sha256 "cb585f52e8e97f7daada13608c13dd8c090d11086c33fef5b233a4086e8d4c23"
    end
    if Hardware::CPU.intel?
      url "https://github.com/bigwalkdoe/logcut/releases/download/v0.3.0/logcut-x86_64-apple-darwin.tar.gz"
      sha256 "729ffb1a58b5558737b3db00ede0325cd79bb57f09d49384f3520f8b4104a30f"
    end
  end
  if OS.linux? && Hardware::CPU.intel?
    url "https://github.com/bigwalkdoe/logcut/releases/download/v0.3.0/logcut-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "7996f33a7222214379b56f2404784228fa5d10d90c8a1e7b669b7fb69cc5ae74"
  end
  license any_of: ["MIT", "Apache-2.0"]

  BINARY_ALIASES = {
    "aarch64-apple-darwin":     {},
    "x86_64-apple-darwin":      {},
    "x86_64-pc-windows-msvc":   {},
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
      bin.install "logcut"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "logcut"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "logcut"
    end

    install_binary_aliases!

    doc_files = Dir["README.*", "readme.*", "LICENSE", "LICENSE.*", "CHANGELOG.*"]
    leftover_contents = Dir["*"] - doc_files

    pkgshare.install(*leftover_contents) unless leftover_contents.empty?
  end
end
