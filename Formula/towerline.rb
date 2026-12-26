# typed: strict
# frozen_string_literal: true

# Made by Towerline's release (scripts/build.ts in thiagodmont/towerline). Don't edit: the next release replaces it.
class Towerline < Formula
  desc "One queue for every project's CI jobs"
  homepage "https://github.com/thiagodmont/towerline"
  version "0.29.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/thiagodmont/towerline/releases/download/v0.29.0/towerline-0.29.0-darwin-arm64.tar.gz"
      sha256 "c4a7eb3046784c1fa7dd4a4e77a2b116afdf3fe04395f0887a088bafdd2a67cf"
    end
    on_intel do
      url "https://github.com/thiagodmont/towerline/releases/download/v0.29.0/towerline-0.29.0-darwin-x64.tar.gz"
      sha256 "7a734f9ad7b9e90344a8650f31cab1160408a70da1230f05a963eb45c284501c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/thiagodmont/towerline/releases/download/v0.29.0/towerline-0.29.0-linux-arm64.tar.gz"
      sha256 "087304d34d4748a95170545ccf1406aa467d9637e432bed26338fb3ffeb381ba"
    end
    on_intel do
      url "https://github.com/thiagodmont/towerline/releases/download/v0.29.0/towerline-0.29.0-linux-x64.tar.gz"
      sha256 "5e0478053029d9a33c00518c15cd65875aee2bf84c661986e9913f9774c0de5c"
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
