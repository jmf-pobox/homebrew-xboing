# typed: true
# frozen_string_literal: true

# Homebrew formula for XBoing (macOS / Linux brew).
#
# Build + install only.  The brew install provides the game and the
# per-user (personal) high-score table, which the game writes under the
# user's XDG data dir at runtime — no install-time provisioning needed.
#
# There is intentionally NO shared/global leaderboard on this channel:
# the cross-user "machine" board ships only via the Debian .deb (setgid
# games + /var/games), and cross-machine standings are a future API
# leaderboard.  Homebrew sandboxes post_install and cannot provision
# shared state outside its prefix anyway.
class Xboing < Formula
  desc "Classic breakout-style arcade game (1993, modernized for SDL2)"
  homepage "https://github.com/jmf-pobox/xboing-c"
  url "https://github.com/jmf-pobox/xboing-c/archive/refs/tags/v2.5.1.tar.gz"
  sha256 "4580fc18c7064490eecf1c8e92223093040098669eca63e868f00bb5b83a882a"
  license "MIT"

  # Prebuilt bottles built + verified by release.yml on the v2.5.1 tag
  # (macOS arm64, Linux x86_64/aarch64). Unbottled platforms fall back to
  # the source build below automatically.
  bottle do
    root_url "https://github.com/jmf-pobox/xboing-c/releases/download/v2.5.1"
    sha256 cellar: "/home/linuxbrew/.linuxbrew/Cellar", arm64_linux: "baf81add206136fe2c2d7266925e9a3818085ebcab0007758185bd22dd636976"
    sha256 cellar: "/opt/homebrew/Cellar", arm64_tahoe: "87d21c637e82553676ad661295eec2b4dd2ff9ef322e78200be6c668e9f16408"
    sha256 cellar: "/home/linuxbrew/.linuxbrew/Cellar", x86_64_linux: "fdca3f56eada43e16c26f852a90b351f96ea9c27d0206d40612ada446621ce4f"
  end

  head "https://github.com/jmf-pobox/xboing-c.git", branch: "master"

  depends_on "cmake" => :build
  depends_on "pkg-config" => :build
  depends_on "sdl2-compat"
  depends_on "sdl2_image"
  depends_on "sdl2_mixer"
  depends_on "sdl2_ttf"

  def install
    system "cmake", "-S", ".", "-B", "build", *std_cmake_args
    system "cmake", "--build", "build"
    system "cmake", "--install", "build"
  end

  test do
    assert_match "xboing #{version}", shell_output("#{bin}/xboing -version")
  end
end
