class Bcmr < Formula
  desc "Better Copy Move Remove - A modern, safe file operation tool"
  homepage "https://github.com/Bengerthelorf/bcmr"
  license "Apache-2.0"

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/Bengerthelorf/bcmr/releases/download/v0.8.0/bcmr-aarch64-macos.tar.gz"
      sha256 "237b197d35b18ae583af8489f3a2fe01638b911961665d3b029706375a2adae3"
    else
      url "https://github.com/Bengerthelorf/bcmr/releases/download/v0.8.0/bcmr-x86_64-macos.tar.gz"
      sha256 "ef2b6b6a1cf3b4b6b9e0b4a99f20735c1295f2a1fed55c46291d9817230e9549"
    end
  elsif OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/Bengerthelorf/bcmr/releases/download/v0.8.0/bcmr-aarch64-linux.tar.gz"
      sha256 "18da3bccbe02882af20c5edaeaaa2d4437bb700b6d94a1267f3daac9cdb94682"
    else
      url "https://github.com/Bengerthelorf/bcmr/releases/download/v0.8.0/bcmr-x86_64-linux.tar.gz"
      sha256 "136d6f4b9612800c95bbe3d08daa4232cd20448878085d21b2b68fbc45f1b1d9"
    end
  end

  def install
    bin.install "bcmr"
    generate_completions_from_executable(bin/"bcmr", "completions")
  end

  def caveats
    <<~EOS
      To enable bcp, bmv and brm in Zsh, add to ~/.zshrc:
        eval "$(bcmr init zsh --cmd b)"
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bcmr --version")
    assert_path_exists bash_completion/"bcmr"
    assert_path_exists zsh_completion/"_bcmr"
    assert_path_exists fish_completion/"bcmr.fish"
  end
end
