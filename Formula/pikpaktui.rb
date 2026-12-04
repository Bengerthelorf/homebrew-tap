class Pikpaktui < Formula
  desc "TUI and CLI client for PikPak cloud storage"
  homepage "https://github.com/Bengerthelorf/pikpaktui"
  license "Apache-2.0"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/Bengerthelorf/pikpaktui/releases/download/v0.0.69/pikpaktui-aarch64-macos.tar.gz"
      sha256 "cef6ab281373caef898999824c1a161914102dbee7012f0976063fdc7e63498b"
    else
      url "https://github.com/Bengerthelorf/pikpaktui/releases/download/v0.0.69/pikpaktui-x86_64-macos.tar.gz"
      sha256 "75d6a3b493b67c406981f51eb9314d982292c2ce73b042586d4d164edf96ebc3"
    end
  elsif OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/Bengerthelorf/pikpaktui/releases/download/v0.0.69/pikpaktui-aarch64-linux.tar.gz"
      sha256 "486503f6fc24fb35e5a6a5f9099becec502bd457cc59149b07e3b4042689befa"
    else
      url "https://github.com/Bengerthelorf/pikpaktui/releases/download/v0.0.69/pikpaktui-x86_64-linux.tar.gz"
      sha256 "221964b8c51bf4c6dccfc9ebb21f3ff7ba912545ad58cf7d41627d28c8b9b2cc"
    end
  end

  def install
    bin.install "pikpaktui"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pikpaktui --version")
  end
end
