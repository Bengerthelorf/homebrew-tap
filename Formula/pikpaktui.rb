class Pikpaktui < Formula
  desc "TUI and CLI client for PikPak cloud storage"
  homepage "https://github.com/Bengerthelorf/pikpaktui"
  license "Apache-2.0"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/Bengerthelorf/pikpaktui/releases/download/v0.0.72/pikpaktui-aarch64-macos.tar.gz"
      sha256 "c16207967af4d627deeee7015a5aeb4d6022a6f03e1aa3328320021dc127f551"
    else
      url "https://github.com/Bengerthelorf/pikpaktui/releases/download/v0.0.72/pikpaktui-x86_64-macos.tar.gz"
      sha256 "09f2689d98bb2708f6a4cd2193e7a3cf2bee389bcff8e6ba9fc602327fea0f5d"
    end
  elsif OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/Bengerthelorf/pikpaktui/releases/download/v0.0.72/pikpaktui-aarch64-linux.tar.gz"
      sha256 "acedea16c1c5b4db1dfca1ffcdd9ea9474fc36a42cff38f1eae8498e32521e3b"
    else
      url "https://github.com/Bengerthelorf/pikpaktui/releases/download/v0.0.72/pikpaktui-x86_64-linux.tar.gz"
      sha256 "ecacd82ae91332f26430d39c3a18e7c3e9359f33f5b5bac5eb79543c39e4d011"
    end
  end

  def install
    bin.install "pikpaktui"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pikpaktui --version")
  end
end
