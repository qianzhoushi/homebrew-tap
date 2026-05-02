class LsusbIokit < Formula
  desc "macOS-native lsusb implementation built with Swift and IOKit"
  homepage "https://github.com/YOUR_GITHUB_USERNAME/lsusb-iokit"
  url "https://github.com/YOUR_GITHUB_USERNAME/lsusb-iokit/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "REPLACE_WITH_REAL_SHA256"
  license "REPLACE_WITH_SPDX_LICENSE"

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
