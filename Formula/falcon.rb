class Falcon < Formula
  desc "Rust-powered static analysis for Flutter and Dart"
  homepage "https://github.com/viveky259259/falcon"
  version "0.8.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/viveky259259/falcon/releases/download/v0.8.1/falcon-0.8.1-macos-arm64.tar.gz"
      sha256 "3bbd7e78570831e7570d1f96bf337be89626132cc99fa686a604375b0ec4fecc"
    end

    on_intel do
      url "https://github.com/viveky259259/falcon/releases/download/v0.8.1/falcon-0.8.1-macos-x64.tar.gz"
      sha256 "bd41a43552ec22986ea90e8c41c39807378167e9f9e93ca1d73ea42c1d46d9dc"
    end
  end

  def install
    package_dir = Dir["falcon-#{version}-macos-*"].first || "."
    bin.install "#{package_dir}/falcon"
    bin.install "#{package_dir}/falcon-flutter" if File.exist?("#{package_dir}/falcon-flutter")
    bin.install "#{package_dir}/falcon-lsp"
    bin.install "#{package_dir}/falcon-mcp"
    prefix.install "#{package_dir}/README.md" if File.exist?("#{package_dir}/README.md")
    prefix.install "#{package_dir}/LICENSE" if File.exist?("#{package_dir}/LICENSE")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/falcon --version")
    assert_match version.to_s, shell_output("#{bin}/falcon-lsp --version")
    assert_match version.to_s, shell_output("#{bin}/falcon-mcp --version")
  end
end
