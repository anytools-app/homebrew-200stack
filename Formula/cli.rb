class Cli < Formula
  desc "200stack の CLI"
  homepage "https://www.200stack.com/ai/"
  version "0.7.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/anytools-app/homebrew-200stack/releases/download/stack200-cli-v0.7.0/stack200-cli-aarch64-apple-darwin.tar.xz"
      sha256 "dbc5bf6df98a7ce7a3071bc7f367a20895b4b435d2ad9a8f9992f79edbcbef60"
    end
    if Hardware::CPU.intel?
      url "https://github.com/anytools-app/homebrew-200stack/releases/download/stack200-cli-v0.7.0/stack200-cli-x86_64-apple-darwin.tar.xz"
      sha256 "8c3046735f1cc142cc228a14306f01b344e1c910fa56d9e2a886a2068d49c6cc"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/anytools-app/homebrew-200stack/releases/download/stack200-cli-v0.7.0/stack200-cli-aarch64-unknown-linux-musl.tar.xz"
      sha256 "40f714fc68b78e6d4a9908685573d5662ce4ebbd6a2d74834f27f1a103647c0b"
    end
    if Hardware::CPU.intel?
      url "https://github.com/anytools-app/homebrew-200stack/releases/download/stack200-cli-v0.7.0/stack200-cli-x86_64-unknown-linux-musl.tar.xz"
      sha256 "bbf453d9a45c86cd2885466cdfdd1c5e7d625194760ad3e154f31e4eab63dbf8"
    end
  end

  BINARY_ALIASES = {
    "aarch64-apple-darwin":               {},
    "aarch64-unknown-linux-gnu":          {},
    "aarch64-unknown-linux-musl-dynamic": {},
    "aarch64-unknown-linux-musl-static":  {},
    "x86_64-apple-darwin":                {},
    "x86_64-unknown-linux-gnu":           {},
    "x86_64-unknown-linux-musl-dynamic":  {},
    "x86_64-unknown-linux-musl-static":   {},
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
      bin.install "200stack"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "200stack"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "200stack"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "200stack"
    end

    install_binary_aliases!

    # Homebrew will automatically install these, so we don't need to do that
    doc_files = Dir["README.*", "readme.*", "LICENSE", "LICENSE.*", "CHANGELOG.*"]
    leftover_contents = Dir["*"] - doc_files

    # Install any leftover files in pkgshare; these are probably config or
    # sample files.
    pkgshare.install(*leftover_contents) unless leftover_contents.empty?
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/200stack --version")
  end
end
