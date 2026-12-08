class Inspectah < Formula
  desc "Inspect RHEL/CentOS hosts and produce bootc image artifacts"
  homepage "https://github.com/marrusl/inspectah"
  version "0.9.1-beta.1"
  url "https://github.com/marrusl/inspectah/releases/download/v0.9.1-beta.1/inspectah-darwin-arm64"
  sha256 "78ef6a9fe2a6beee2f87aa1fc47ee9e55747685774e3ae958a6a7062fee3db3a"
  license "MIT"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "inspectah-darwin-arm64" => "inspectah"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/inspectah version")
  end
end
