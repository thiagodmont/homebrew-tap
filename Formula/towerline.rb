# typed: strict
# frozen_string_literal: true

# Made by Towerline's release (scripts/build.ts in thiagodmont/towerline). Don't edit: the next release replaces it.
class Towerline < Formula
  desc "One queue for every project's CI jobs"
  homepage "https://github.com/thiagodmont/towerline"
  version "0.33.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/thiagodmont/towerline/releases/download/v0.33.0/towerline-0.33.0-darwin-arm64.tar.gz"
      sha256 "36f7a893015093247661f749cdaed1409b2216a994b326ccaa3daf1194205cba"
    end
    on_intel do
      url "https://github.com/thiagodmont/towerline/releases/download/v0.33.0/towerline-0.33.0-darwin-x64.tar.gz"
      sha256 "4d68ea9e3662332562d0369765c9946ade5d07286d79d8540d4403110b3133c6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/thiagodmont/towerline/releases/download/v0.33.0/towerline-0.33.0-linux-arm64.tar.gz"
      sha256 "e7ff8a2925903fd4f3d4054e5e15e832162f3cb68e84ccc10386a0f0c72a79e4"
    end
    on_intel do
      url "https://github.com/thiagodmont/towerline/releases/download/v0.33.0/towerline-0.33.0-linux-x64.tar.gz"
      sha256 "b9e478b59181d4232f3e28bf8a84fbebf2b1e314fa1b9917116555828dd6270b"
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
