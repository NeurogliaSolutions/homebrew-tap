class Nspace < Formula
  desc "CLI oficial de Neuroglia Space para editar Espacios y diapositivas"
  homepage "https://neuroglia.space"
  version "0.1.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/NeurogliaSolutions/nspace/releases/download/v0.1.0/nspace-darwin-arm64", using: :nounzip
      sha256 "2682c0b041bf2ec08961c2292c708a8864f1c6e529a9615376add6d477e80a97"
    end
    on_intel do
      url "https://github.com/NeurogliaSolutions/nspace/releases/download/v0.1.0/nspace-darwin-x64", using: :nounzip
      sha256 "77b8e384b7db473f9a97018565f2df33ab02754eac9db79cef7436c0865b5e84"
    end
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/NeurogliaSolutions/nspace/releases/download/v0.1.0/nspace-linux-x64", using: :nounzip
    sha256 "2beae358e800b635ffa3e7f9fab7e012c057398e66a98bd9bf9d367ab52bb967"
  end

  def install
    binary = Dir["nspace-*"].first
    chmod 0755, binary
    bin.install binary => "nspace"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/nspace --version")
  end
end
