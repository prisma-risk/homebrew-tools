class AirliftAT072 < Formula
  desc "Prisma Risk upload utility"
  homepage "https://github.com/prisma-risk/homebrew-tools"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/prisma-risk/homebrew-tools/releases/download/airlift-v0.7.2/airlift-v0.7.2-aarch64-apple-darwin.tar.gz"
      sha256 "a4fbee6d515f9350055e5c7f60680c97332ac98a97de1e8685b3d8f082115372"
    end
    on_intel do
      url "https://github.com/prisma-risk/homebrew-tools/releases/download/airlift-v0.7.2/airlift-v0.7.2-x86_64-apple-darwin.tar.gz"
      sha256 "4944ec40dbca67a4cc7641bf47fadfd375f165cfdf33fb0f4ec3ff237c1a6d2c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/prisma-risk/homebrew-tools/releases/download/airlift-v0.7.2/airlift-v0.7.2-aarch64-unknown-linux-musl.tar.gz"
      sha256 "e62e66973c8a5ce83660d4986f44ec2a60caefe288bff5cb7744e5ac6c344335"
    end
    on_intel do
      url "https://github.com/prisma-risk/homebrew-tools/releases/download/airlift-v0.7.2/airlift-v0.7.2-x86_64-unknown-linux-musl.tar.gz"
      sha256 "30869be62bb218d396e75702dd05bd640fe907e3f12af20430402da45dfccedd"
    end
  end

  def install
    bin.install "airlift"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/airlift --version")
  end
end
