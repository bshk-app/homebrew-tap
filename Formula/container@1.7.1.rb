# typed: strict

class ContainerAT171 < Formula
  desc "Create and run Linux containers using lightweight virtual machines"
  homepage "https://github.com/beshkenadze/container"
  url "https://github.com/beshkenadze/container/releases/download/1.7.1-bshk.3/container-1.7.1-bshk.3-installer-signed.pkg"
  version "1.7.1-bshk.3"
  sha256 "cbce0e28a18ec51d126a5701e993de427e0f7d131189b4aa324ea24e532bfe4d"
  license "Apache-2.0"

  keg_only :versioned_formula

  depends_on arch: :arm64
  depends_on macos: :tahoe

  def install
    system "pkgutil", "--expand-full", cached_download, "expanded"
    prefix.install Dir[buildpath/"expanded/Payload/*"]
  end

  test do
    assert_match "1.7.1", shell_output("#{bin}/container --version")
  end
end
