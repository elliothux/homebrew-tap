class Wasmoffice < Formula
  desc "Standalone CLI for inspecting, converting, editing, and rendering Office and PDF documents"
  homepage "https://wasmoffice.dev"
  version "0.0.5"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/elliothux/wasmoffice/releases/download/v0.0.5/wasmoffice-cli-darwin-arm64.tar.gz"
      sha256 "6b0899e80c305456dc61ba01d92e910d8532d2b3be730a0e32172565a46b6c9b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/elliothux/wasmoffice/releases/download/v0.0.5/wasmoffice-cli-linux-arm64.tar.gz"
      sha256 "e03f764ffeda7ec96ea6bcbfa274e49c88394e6a5d966f8cd1267c62d5acf237"
    end
    on_intel do
      url "https://github.com/elliothux/wasmoffice/releases/download/v0.0.5/wasmoffice-cli-linux-x64.tar.gz"
      sha256 "3a1f6a353eb28772560f1dcc769f316643be330adceb3a099fd1924ef063866f"
    end
  end

  def install
    bin.install "wasmoffice"
    doc.install "LICENSE" if File.exist?("LICENSE")
    doc.install "NOTICE" if File.exist?("NOTICE")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/wasmoffice --version")
  end
end
