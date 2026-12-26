# typed: strict
# frozen_string_literal: true

# Made by Towerline's release (scripts/build.ts in thiagodmont/towerline). Don't edit: the next release replaces it.
class Towerline < Formula
  desc "One queue for every project's CI jobs"
  homepage "https://github.com/thiagodmont/towerline"
  version "0.31.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/thiagodmont/towerline/releases/download/v0.31.0/towerline-0.31.0-darwin-arm64.tar.gz"
      sha256 "73f412f81536ed9887259fd18b0c67186477897a6bd92a5e909e42acdbc8bbf3"
    end
    on_intel do
      url "https://github.com/thiagodmont/towerline/releases/download/v0.31.0/towerline-0.31.0-darwin-x64.tar.gz"
      sha256 "c975f390113c4fb860ae04cd3d82a8a4b1f952d18302623dc4b0d0113d8b3f61"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/thiagodmont/towerline/releases/download/v0.31.0/towerline-0.31.0-linux-arm64.tar.gz"
      sha256 "f03e402389eeb835b9840156d05b768bdcd9b15bb497fb34afe323e5700b7357"
    end
    on_intel do
      url "https://github.com/thiagodmont/towerline/releases/download/v0.31.0/towerline-0.31.0-linux-x64.tar.gz"
      sha256 "35e18eecbb0e40b39d1b7395952402fb97ecb20ada32a5142c65a4e10bbd3e4b"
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
