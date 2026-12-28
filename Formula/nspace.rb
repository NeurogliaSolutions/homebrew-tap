class Nspace < Formula
  desc "CLI oficial de Neuroglia Space para editar Espacios y diapositivas"
  homepage "https://neuroglia.space"
  version "0.2.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/NeurogliaSolutions/nspace/releases/download/v0.2.0/nspace-darwin-arm64", using: :nounzip
      sha256 "d8ebeddbeb757013632fc89d6111b4cc6c6fa73dd117799bb28880bfa66bf1a1"
    end
    on_intel do
      url "https://github.com/NeurogliaSolutions/nspace/releases/download/v0.2.0/nspace-darwin-x64", using: :nounzip
      sha256 "05034bd8f3850ef4435ca88fa23f40487da18d1e1870c270cdfad7f50d3424a9"
    end
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/NeurogliaSolutions/nspace/releases/download/v0.2.0/nspace-linux-x64", using: :nounzip
    sha256 "b79cd7de448da2952bced0445acf65992e601c5fdfa8b959230d23ba4306f84e"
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
