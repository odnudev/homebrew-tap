class Odnu < Formula
  desc "Runtime for coding agents where every turn is a diff you can keep or undo"
  homepage "https://github.com/odnudev/odnu"
  version "0.30.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/odnudev/odnu/releases/download/v0.30.0/odnu-macos-arm64"
      sha256 "1ec1cf090989de2d88b0f1e18ecd7af01af0151cc14dc3de6ef88827e40bd519"
    else
      url "https://github.com/odnudev/odnu/releases/download/v0.30.0/odnu-macos-x86_64"
      sha256 "81d8406d7ef6e35d6bf0fb3ccb1deaabafff538e22d71991dd51eecd32233d85"
    end
  end

  on_linux do
    url "https://github.com/odnudev/odnu/releases/download/v0.30.0/odnu-linux-x86_64"
    sha256 "2c6907d81f1575d41fb638e200d9265f96c80c8c6178162c3a8abe4a0d62a2cd"

    depends_on arch: :x86_64
  end

  def install
    bin.install Dir["odnu-*"].first => "odnu"
  end

  test do
    assert_match "odnu #{version}", shell_output("#{bin}/odnu --version")
  end
end
