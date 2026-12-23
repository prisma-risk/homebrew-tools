class AirliftAT073 < Formula
  desc "PrismaRisk upload utility"
  homepage "https://github.com/prisma-risk/homebrew-tools"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/prisma-risk/homebrew-tools/releases/download/airlift-v0.7.3/airlift-v0.7.3-aarch64-apple-darwin.tar.gz"
      sha256 "1831bf1e4d4566368ea871c8c03b6a8aa848ff51483dc8c22172c00d0c189ab6"
    end
    on_intel do
      url "https://github.com/prisma-risk/homebrew-tools/releases/download/airlift-v0.7.3/airlift-v0.7.3-x86_64-apple-darwin.tar.gz"
      sha256 "1d0a7d4aef050d441b41b02b9170223331b17d572003b21422d59dc317a0a55c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/prisma-risk/homebrew-tools/releases/download/airlift-v0.7.3/airlift-v0.7.3-aarch64-unknown-linux-musl.tar.gz"
      sha256 "ad52a804c1cf6778fcf3117417d5afd478594eaa6b720b97d3813814d8bba8c5"
    end
    on_intel do
      url "https://github.com/prisma-risk/homebrew-tools/releases/download/airlift-v0.7.3/airlift-v0.7.3-x86_64-unknown-linux-musl.tar.gz"
      sha256 "7dba4623a35839780a64dc9791ba150a33a25965c53596d336cb74bd7b3701e1"
    end
  end

  def install
    bin.install "airlift"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/airlift --version")
  end
end
