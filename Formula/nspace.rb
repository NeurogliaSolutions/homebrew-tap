class Nspace < Formula
  desc "CLI oficial de Neuroglia Space para editar Espacios y diapositivas"
  homepage "https://neuroglia.space"
  version "0.2.1"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/NeurogliaSolutions/nspace/releases/download/v0.2.1/nspace-darwin-arm64", using: :nounzip
      sha256 "d0ba928dc207344b0a5ce74b8e31b1aa944ceb346dcef908891a1cc5bc61ac79"
    end
    on_intel do
      url "https://github.com/NeurogliaSolutions/nspace/releases/download/v0.2.1/nspace-darwin-x64", using: :nounzip
      sha256 "475347e820321e9539bad10252901807f65a868cc2281a6f37e179797cb7a648"
    end
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/NeurogliaSolutions/nspace/releases/download/v0.2.1/nspace-linux-x64", using: :nounzip
    sha256 "9f2b679ffe6083557bf476fa31be9ffbd7ce00538d4e3f067f11b85cb61a0d24"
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
