# typed: strict
# frozen_string_literal: true

# Made by Towerline's release (scripts/build.ts in thiagodmont/towerline). Don't edit: the next release replaces it.
class Towerline < Formula
  desc "One queue for every project's CI jobs"
  homepage "https://github.com/thiagodmont/towerline"
  version "0.25.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/thiagodmont/towerline/releases/download/v0.25.0/towerline-0.25.0-darwin-arm64.tar.gz"
      sha256 "7b56479a9d36e8f4d39fd20af45796504e56dbd2d0019bf9c29c904cc544f7d1"
    end
    on_intel do
      url "https://github.com/thiagodmont/towerline/releases/download/v0.25.0/towerline-0.25.0-darwin-x64.tar.gz"
      sha256 "31b2437dde74fdbafe6068b136a05e0ae0221d1a930ee092ba70d4d187d10817"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/thiagodmont/towerline/releases/download/v0.25.0/towerline-0.25.0-linux-arm64.tar.gz"
      sha256 "40cfed8a0d67997ded79991c1fb9358a8e2c4339de6036769ce43ee1abf4d597"
    end
    on_intel do
      url "https://github.com/thiagodmont/towerline/releases/download/v0.25.0/towerline-0.25.0-linux-x64.tar.gz"
      sha256 "21252fa1a6839fd067f257e04419291ad40ab56f2868cc90934d9b68b1f01d9c"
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
