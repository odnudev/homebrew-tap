class Odnu < Formula
  desc "Runtime for coding agents where every turn is a diff you can keep or undo"
  homepage "https://github.com/odnudev/odnu"
  version "0.33.1"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/odnudev/odnu/releases/download/v0.33.1/odnu-macos-arm64"
      sha256 "3c51874175b5ec9968131b481d8789bf8688606848edb3c4fec17d89ca61bf68"
    else
      url "https://github.com/odnudev/odnu/releases/download/v0.33.1/odnu-macos-x86_64"
      sha256 "2edbd412e15aefda73d26ebeb077d9d6353a421cc178387814fca39d8e0fe315"
    end
  end

  on_linux do
    url "https://github.com/odnudev/odnu/releases/download/v0.33.1/odnu-linux-x86_64"
    sha256 "47f6af9648cc7e3e8852d653f2a4f793fa53371ad2a4691c775906e1e65c8eca"

    depends_on arch: :x86_64
  end

  def install
    bin.install Dir["odnu-*"].first => "odnu"
  end

  test do
    assert_match "odnu #{version}", shell_output("#{bin}/odnu --version")
  end
end
