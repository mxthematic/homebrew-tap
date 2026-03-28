class Openproof < Formula
  desc "Conversational theorem prover for Lean 4"
  homepage "https://github.com/mxthematic/openproof"
  version "0.1.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mxthematic/openproof/releases/download/v0.1.1/openproof-v0.1.1-aarch64-apple-darwin.tar.gz"
      sha256 "ba4e22baf1b67b7dc2b83663d5e95cba73489137f4a1fa4dcce7188646e86ccc"
    end
    on_intel do
      url "https://github.com/mxthematic/openproof/releases/download/v0.1.1/openproof-v0.1.1-x86_64-apple-darwin.tar.gz"
      sha256 "40d35913cb0bacb4e3f23ba7124bafcbcab0e65f988d09cdda6207b0f7e795cc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mxthematic/openproof/releases/download/v0.1.1/openproof-v0.1.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "403634f21d900657a9a87918508c632e594c983d9c4be795d5c4b12fc310f570"
    end
    on_intel do
      url "https://github.com/mxthematic/openproof/releases/download/v0.1.1/openproof-v0.1.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "93a524ec32647e00faab5415df987da0e1c2151fcea333ad6a172672981c0e9a"
    end
  end

  def install
    bin.install "openproof"
  end

  test do
    assert_match "openproof", shell_output("#{bin}/openproof --help", 1)
  end
end
