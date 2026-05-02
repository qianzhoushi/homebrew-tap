class LsusbIokit < Formula
  desc "macOS-native lsusb implementation built with Swift and IOKit"
  homepage "https://github.com/qianzhoushi/lsusb-iokit"
  url "https://github.com/qianzhoushi/lsusb-iokit/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "4677c45304e7839308274ff31eca39db8e5367bda0f41918f13cccea6c48d498"
  license "MIT"

  depends_on :macos
  depends_on xcode: ["15.0", :build]

  def install
    system "mkdir", "-p", ".swift-cache", ".build"
    system(
      "env",
      "CLANG_MODULE_CACHE_PATH=#{buildpath}/.swift-cache",
      "swift",
      "build",
      "--disable-sandbox",
      "--build-path",
      "#{buildpath}/.build",
      "-c",
      "release"
    )
    bin.install buildpath/".build/release/lsusb"
  end

  test do
    output = shell_output("#{bin}/lsusb --json")
    assert_match "[", output
  end
end
