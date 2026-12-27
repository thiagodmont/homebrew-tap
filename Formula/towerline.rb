# typed: strict
# frozen_string_literal: true

# Made by Towerline's release (scripts/build.ts in thiagodmont/towerline). Don't edit: the next release replaces it.
class Towerline < Formula
  desc "One queue for every project's CI jobs"
  homepage "https://github.com/thiagodmont/towerline"
  version "0.32.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/thiagodmont/towerline/releases/download/v0.32.0/towerline-0.32.0-darwin-arm64.tar.gz"
      sha256 "9b01a9e933c7cc4820cec4939b7c074673c38aeb06a891586471c414ce7eff1e"
    end
    on_intel do
      url "https://github.com/thiagodmont/towerline/releases/download/v0.32.0/towerline-0.32.0-darwin-x64.tar.gz"
      sha256 "730cf6c6fcc75631b241e724775c0b0391b3f023903f5b760ce8fff471d82695"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/thiagodmont/towerline/releases/download/v0.32.0/towerline-0.32.0-linux-arm64.tar.gz"
      sha256 "7b7445e6fda7357b58fb1434c45327bfbd4c576522f79785d6904a32b05acf29"
    end
    on_intel do
      url "https://github.com/thiagodmont/towerline/releases/download/v0.32.0/towerline-0.32.0-linux-x64.tar.gz"
      sha256 "7248f47587c38c944bae4b94e4eb43bd7c8d69811db07b1c590b090ba126f2d3"
    end
  end

  def install
    bin.install "towerline"
    # The menu bar icon's helper (`towerline menu`) and the service's launcher (`towerline agent install`), off the PATH.
    libexec.install "towerline-menubar", "towerline-launcher" if OS.mac?
  end

  def caveats
    <<~EOS
      The agent starts on demand. To keep it running as a launchd service (macOS):
        towerline agent install
      Installed before 0.29.0? Run that again, once: macOS then stops asking about Documents at each upgrade.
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
