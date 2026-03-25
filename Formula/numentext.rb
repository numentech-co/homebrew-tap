# typed: false
# frozen_string_literal: true

# This formula is auto-updated by GoReleaser on each release.
class Numentext < Formula
  desc "Terminal-based IDE inspired by Borland C++"
  homepage "https://github.com/numentech-co/numentext"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/numentech-co/numentext/releases/download/v0.0.0/numentext_0.0.0_darwin_arm64.tar.gz"
      sha256 "PLACEHOLDER"
    end
    if Hardware::CPU.intel?
      url "https://github.com/numentech-co/numentext/releases/download/v0.0.0/numentext_0.0.0_darwin_amd64.tar.gz"
      sha256 "PLACEHOLDER"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/numentech-co/numentext/releases/download/v0.0.0/numentext_0.0.0_linux_arm64.tar.gz"
      sha256 "PLACEHOLDER"
    end
    if Hardware::CPU.intel?
      url "https://github.com/numentech-co/numentext/releases/download/v0.0.0/numentext_0.0.0_linux_amd64.tar.gz"
      sha256 "PLACEHOLDER"
    end
  end

  def install
    bin.install "numentext"
  end

  test do
    system "#{bin}/numentext", "--version"
  end
end
