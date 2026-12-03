class Decant < Formula
  desc "Analyze AI coding agent sessions: tokens, context windows, and cost"
  homepage "https://github.com/dosu-ai/decant"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/dosu-ai/decant/releases/download/v0.19.0/decant-darwin-arm64.tar.gz"
      sha256 "4c973de5396e431e6a01f3712e614e0640b4e88567a5293f11a86092d2de6967"
    end
    on_intel do
      url "https://github.com/dosu-ai/decant/releases/download/v0.19.0/decant-darwin-x64.tar.gz"
      sha256 "bc1fe887b265a34df8c4812387c129e1602f326576525176e0fc7a0395d3f3a3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dosu-ai/decant/releases/download/v0.19.0/decant-linux-arm64.tar.gz"
      sha256 "8435cdb113456ba934d7748ccd9647341e12bf7b3634bd40b958c8468802af13"
    end
    on_intel do
      url "https://github.com/dosu-ai/decant/releases/download/v0.19.0/decant-linux-x64.tar.gz"
      sha256 "13c5ddaaf0c9df2f1115c4d7a9f45d3b8a5ef3016481cd61b90463d68e9d3a74"
    end
  end

  def install
    bin.install "decant"
  end

  def caveats
    <<~EOS
      Run `decant` to start the local UI at http://127.0.0.1:3000
      (it prints the link and opens your browser).
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/decant --version")
  end
end
