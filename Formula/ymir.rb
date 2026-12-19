class Ymir < Formula
  desc "Statically typed language with a linearly typed quantum fragment"
  homepage "https://github.com/bjornaer/ymir"
  version "1.0.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/bjornaer/ymir/releases/download/v1.0.0/ymir_darwin_arm64.tar.gz"
      sha256 "3b8bfd1f04d29586c77a1b921876fcf6d4b3edd9e39f13e79bb8789947d056a9"
    end
    on_intel do
      url "https://github.com/bjornaer/ymir/releases/download/v1.0.0/ymir_darwin_amd64.tar.gz"
      sha256 "522b10e0764a1ac76ae9021820db2fc5ba6afd3ad52622450be673850876e293"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/bjornaer/ymir/releases/download/v1.0.0/ymir_linux_arm64.tar.gz"
      sha256 "5f384c0ce42efe943988e8aa726e847f1d2218d94604b3823a73844b893bf63a"
    end
    on_intel do
      url "https://github.com/bjornaer/ymir/releases/download/v1.0.0/ymir_linux_amd64.tar.gz"
      sha256 "0a135918443af27dfbae9e36eeb5d3cf31cb8a6a3c99fe4d322188f87e67551e"
    end
  end

  def install
    bin.install "ymir"
  end

  test do
    (testpath/"hello.ymr").write <<~YMIR
      module hello

      func main() {
          print("hello")
      }
    YMIR
    assert_equal "hello\n", shell_output("#{bin}/ymir run hello.ymr")
  end
end
