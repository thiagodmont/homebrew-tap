# typed: strict
# frozen_string_literal: true

# Made by Towerline's release (scripts/build.ts in thiagodmont/towerline). Don't edit: the next release replaces it.
class Towerline < Formula
  desc "One queue for every project's CI jobs"
  homepage "https://github.com/thiagodmont/towerline"
  version "0.5.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/thiagodmont/towerline/releases/download/v0.5.0/towerline-0.5.0-darwin-arm64.tar.gz"
      sha256 "2c5248e86aca871dc4ccd84ee925674fc85bcbcccd1963fcdd3ee88e02b9fd31"
    end
    on_intel do
      url "https://github.com/thiagodmont/towerline/releases/download/v0.5.0/towerline-0.5.0-darwin-x64.tar.gz"
      sha256 "58af45f7bf3dfaf4f6afa5969fc59cf39bb444accdeca3f16787aeacfb992b3e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/thiagodmont/towerline/releases/download/v0.5.0/towerline-0.5.0-linux-arm64.tar.gz"
      sha256 "e71ababcda2cd892c29645f4a73978eb02e5b48bfd0dbcfefd981b3034eea930"
    end
    on_intel do
      url "https://github.com/thiagodmont/towerline/releases/download/v0.5.0/towerline-0.5.0-linux-x64.tar.gz"
      sha256 "4036f6c8c9bf32a91017703c18d6097e8dad51bdd6d4a07dfc68882e61150cbb"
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
