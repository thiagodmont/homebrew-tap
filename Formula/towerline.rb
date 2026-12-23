# typed: strict
# frozen_string_literal: true

# Made by Towerline's release (scripts/build.ts in thiagodmont/towerline). Don't edit: the next release replaces it.
class Towerline < Formula
  desc "One queue for every project's CI jobs"
  homepage "https://github.com/thiagodmont/towerline"
  version "0.26.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/thiagodmont/towerline/releases/download/v0.26.1/towerline-0.26.1-darwin-arm64.tar.gz"
      sha256 "228dcd3270b8a0553e112542c27e044c2314506956d4f1ac38d5c7d2ad61404b"
    end
    on_intel do
      url "https://github.com/thiagodmont/towerline/releases/download/v0.26.1/towerline-0.26.1-darwin-x64.tar.gz"
      sha256 "b767afe8ea655856491d72aab3cf3ee4081c9248131fdbcabfb14bf887948dd0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/thiagodmont/towerline/releases/download/v0.26.1/towerline-0.26.1-linux-arm64.tar.gz"
      sha256 "17c1624457f76c29466baefa7238c6ae5e59ca6e7969a439fdd16747b1ae5f91"
    end
    on_intel do
      url "https://github.com/thiagodmont/towerline/releases/download/v0.26.1/towerline-0.26.1-linux-x64.tar.gz"
      sha256 "133d2981bd5aa56ac17bff7fd0dd785b0fb531128fddcda80cd2ce3e3d7b9cea"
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
