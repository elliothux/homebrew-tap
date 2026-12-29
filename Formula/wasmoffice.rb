class Wasmoffice < Formula
  desc "Standalone CLI for inspecting, converting, editing, and rendering Office and PDF documents"
  homepage "https://wasmoffice.dev"
  version "0.0.6"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/elliothux/wasmoffice/releases/download/v0.0.6/wasmoffice-cli-darwin-arm64.tar.gz"
      sha256 "dcd9a7cb2749b8b7831884dd1a4daa5605c7a826bb575a894745b4e795c5d585"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/elliothux/wasmoffice/releases/download/v0.0.6/wasmoffice-cli-linux-arm64.tar.gz"
      sha256 "f3c2303a5c0d973ac9a4a7af97bdd0936c4226010883f1ca46f2f4684d58cc96"
    end
    on_intel do
      url "https://github.com/elliothux/wasmoffice/releases/download/v0.0.6/wasmoffice-cli-linux-x64.tar.gz"
      sha256 "efc7ad7d54b42ef574a598e754076cf570221291dbe2a18744a6699d8c190b2c"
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
