class Fault < Formula
  desc "Pre-commit validation for AI agent output"
  homepage "https://github.com/joeabbey/fault"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/joeabbey/fault/releases/download/v0.1.0/fault-darwin-arm64"
      sha256 "7525483e630df20df4ed0c0c13c59047b03ed8a9f0c7cef52c5c42fe73934c2e"

      def install
        bin.install "fault-darwin-arm64" => "fault"
      end
    end
    on_intel do
      url "https://github.com/joeabbey/fault/releases/download/v0.1.0/fault-darwin-amd64"
      sha256 "1a89b59b2f89d6e73fe7652c29205bb5771dc2352e656d6186afac398f7c1716"

      def install
        bin.install "fault-darwin-amd64" => "fault"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/joeabbey/fault/releases/download/v0.1.0/fault-linux-arm64"
      sha256 "93a5c84a7c57dfd2c1835e3c3ecc34a84a2edc30b829e5a4f0fb1660934a89dd"

      def install
        bin.install "fault-linux-arm64" => "fault"
      end
    end
    on_intel do
      url "https://github.com/joeabbey/fault/releases/download/v0.1.0/fault-linux-amd64"
      sha256 "fe75554e6239583644ae8996ed4572410ecb87bca36829f70aca337d6d1e19a5"

      def install
        bin.install "fault-linux-amd64" => "fault"
      end
    end
  end

  test do
    assert_match "fault", shell_output("#{bin}/fault version")
  end
end
