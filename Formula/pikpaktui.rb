class Pikpaktui < Formula
  desc "TUI and CLI client for PikPak cloud storage"
  homepage "https://github.com/Bengerthelorf/pikpaktui"
  license "Apache-2.0"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/Bengerthelorf/pikpaktui/releases/download/v0.0.71/pikpaktui-aarch64-macos.tar.gz"
      sha256 "f27d44e109ed31cda6660c3464d88d6e323f17a5afa46b5b744917333fb75131"
    else
      url "https://github.com/Bengerthelorf/pikpaktui/releases/download/v0.0.71/pikpaktui-x86_64-macos.tar.gz"
      sha256 "b82b1a66c7cd3f729c084db545102d593b258cfb2a2ef2c7872caac937ab9db4"
    end
  elsif OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/Bengerthelorf/pikpaktui/releases/download/v0.0.71/pikpaktui-aarch64-linux.tar.gz"
      sha256 "38dfbfb3d1cdd1c27111d3dcd5faef6a50dc0ea740f566b55fd9956347fbd217"
    else
      url "https://github.com/Bengerthelorf/pikpaktui/releases/download/v0.0.71/pikpaktui-x86_64-linux.tar.gz"
      sha256 "ea05c2ac0ae34de166686cab6a962c389290b87373a5fbe19be63edb7ff7a6b0"
    end
  end

  def install
    bin.install "pikpaktui"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pikpaktui --version")
  end
end
