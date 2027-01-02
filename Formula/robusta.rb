# Installs the `robusta` executable of one release. The release fills in its
# download URL, version and checksums, and pushes the result to the
# robusta-rs/homebrew-java tap.
class Robusta < Formula
  desc "Fast, Rust-native Java formatter and linter"
  homepage "https://robusta.rs"
  version "0.4.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/robusta-rs/robusta/releases/download/robusta_v0.4.0/robusta-aarch64-apple-darwin"
      sha256 "3385792e0cbf289f2dafff1afc03f6da619189b10938d8e551e4508aae30cebc"
    end
    on_intel do
      url "https://github.com/robusta-rs/robusta/releases/download/robusta_v0.4.0/robusta-x86_64-apple-darwin"
      sha256 "32c0231da0552196329be36698488ee24bdcff2bd34f498a3877ad1e4bc56df9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/robusta-rs/robusta/releases/download/robusta_v0.4.0/robusta-aarch64-unknown-linux-musl"
      sha256 "84517751df4937018aa8c603f7c2c9dee0cea1c48fc97bcad393c00243a97c8d"
    end
    on_intel do
      url "https://github.com/robusta-rs/robusta/releases/download/robusta_v0.4.0/robusta-x86_64-unknown-linux-musl"
      sha256 "35898e3914836f025258c2f57e342b0613b9e5536f1e0107772968c93fb27664"
    end
  end

  def install
    bin.install Dir["robusta-*"].first => "robusta"
  end

  test do
    assert_equal "Version: #{version}", shell_output("#{bin}/robusta --version").strip
  end
end
