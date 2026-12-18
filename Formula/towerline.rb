# typed: strict
# frozen_string_literal: true

# Made by Towerline's release (scripts/build.ts in thiagodmont/towerline). Don't edit: the next release replaces it.
class Towerline < Formula
  desc "One queue for every project's CI jobs"
  homepage "https://github.com/thiagodmont/towerline"
  version "0.14.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/thiagodmont/towerline/releases/download/v0.14.0/towerline-0.14.0-darwin-arm64.tar.gz"
      sha256 "aa74ae364a3fe0b02663abf5b87f821bcb24327b95fc85f85791151599b5cff4"
    end
    on_intel do
      url "https://github.com/thiagodmont/towerline/releases/download/v0.14.0/towerline-0.14.0-darwin-x64.tar.gz"
      sha256 "87f4500333776e2c7adac6843636fc043cc064488c6b957020ea8357180901cb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/thiagodmont/towerline/releases/download/v0.14.0/towerline-0.14.0-linux-arm64.tar.gz"
      sha256 "bf9496e4fe1bee6fb6ce99384cc675e1b95c6461d2e175587a7d9cef83610cfe"
    end
    on_intel do
      url "https://github.com/thiagodmont/towerline/releases/download/v0.14.0/towerline-0.14.0-linux-x64.tar.gz"
      sha256 "3d623d5f144a59f2db40473e7fe22a8f94ccd32ce16ef62216f92556069000b8"
    end
  end

  def install
    bin.install "towerline"
    # The menu bar icon's helper (`towerline menu`), off the PATH.
    libexec.install "towerline-menubar" if OS.mac?
  end

  def caveats
    <<~EOS
      The agent starts on demand. To keep it running as a launchd service (macOS):
        towerline agent install
      After an upgrade the agent restarts into the new version once nothing runs or waits.
      One from 0.1.0 doesn't: once `towerline ls` shows nothing, run `towerline agent install`
      again if you installed it with 0.1.0, else `towerline agent restart`.
      To see what runs and waits in the menu bar (macOS): towerline menu
    EOS
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/towerline --version").strip
    assert_match "no agent runs", shell_output("TOWERLINE_HOME=#{testpath}/tl #{bin}/towerline ls")
  end
end
