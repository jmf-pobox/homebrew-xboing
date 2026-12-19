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
  url "https://github.com/jmf-pobox/xboing-c/archive/refs/tags/v2.5.0.tar.gz"
  sha256 "82ce5abb6f39d5dc0124a82e848324fdb38b7b99172334a0ea23c546162a9cf9"
  license "MIT"

  # Prebuilt bottles built + verified by release.yml on the v2.5.0 tag
  # (macOS arm64, Linux x86_64/aarch64). Unbottled platforms fall back to
  # the source build below automatically.
  bottle do
    root_url "https://github.com/jmf-pobox/xboing-c/releases/download/v2.5.0"
    sha256 cellar: "/home/linuxbrew/.linuxbrew/Cellar", arm64_linux: "42909c4e8bc6141057c33badd467e9ede8c8ddbe540170d0acd67983534d00c0"
    sha256 cellar: "/opt/homebrew/Cellar", arm64_tahoe: "767689b9c8b0754d94164d37489a1bc695d89eb1617573d2a0ccebe0c4a7790c"
    sha256 cellar: "/home/linuxbrew/.linuxbrew/Cellar", x86_64_linux: "94e570b4dedcbd6cecbb1998c955f460b27364d67a1e7e691eb3b9cb9c6dda5a"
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
