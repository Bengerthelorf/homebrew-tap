class Pikpaktui < Formula
  desc "TUI and CLI client for PikPak cloud storage"
  homepage "https://github.com/Bengerthelorf/pikpaktui"
  license "Apache-2.0"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/Bengerthelorf/pikpaktui/releases/download/v0.0.70/pikpaktui-aarch64-macos.tar.gz"
      sha256 "62b8d77e1ab9ed47b497cd7d863b7533e7191293270bf8e611b2490c36b60839"
    else
      url "https://github.com/Bengerthelorf/pikpaktui/releases/download/v0.0.70/pikpaktui-x86_64-macos.tar.gz"
      sha256 "678eafff73174bd99678580f0e28f4bb5008f916d250e1cd38dafd69d3b6d704"
    end
  elsif OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/Bengerthelorf/pikpaktui/releases/download/v0.0.70/pikpaktui-aarch64-linux.tar.gz"
      sha256 "ccf8786e6e4dc8db6e10599743ac03f62226cc7e1612c65aa27275de2a36260a"
    else
      url "https://github.com/Bengerthelorf/pikpaktui/releases/download/v0.0.70/pikpaktui-x86_64-linux.tar.gz"
      sha256 "0bbc7a3264396f32df903ceac8b5c4e315b2c6ffb0da895ba1e934c963daf3c7"
    end
  end

  def install
    bin.install "pikpaktui"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pikpaktui --version")
  end
end
