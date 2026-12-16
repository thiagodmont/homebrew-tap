# typed: strict
# frozen_string_literal: true

# Made by Towerline's release (scripts/build.ts in thiagodmont/towerline). Don't edit: the next release replaces it.
class Towerline < Formula
  desc "One queue for every project's CI jobs"
  homepage "https://github.com/thiagodmont/towerline"
  version "0.6.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/thiagodmont/towerline/releases/download/v0.6.0/towerline-0.6.0-darwin-arm64.tar.gz"
      sha256 "1d01ebfdd998148ff8aaab88263f0359d0771c94fe2a8fc17cdbf5616ee46159"
    end
    on_intel do
      url "https://github.com/thiagodmont/towerline/releases/download/v0.6.0/towerline-0.6.0-darwin-x64.tar.gz"
      sha256 "2e93b700b2f6c31bfc6dd5fb957f906d44cf21c3bb1de083be4233786507a0f5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/thiagodmont/towerline/releases/download/v0.6.0/towerline-0.6.0-linux-arm64.tar.gz"
      sha256 "6abddf5f9bfbb93c8cb16156e856b45e4d320b91868c8e525ce7f4c247c2f0b3"
    end
    on_intel do
      url "https://github.com/thiagodmont/towerline/releases/download/v0.6.0/towerline-0.6.0-linux-x64.tar.gz"
      sha256 "1be84d4ca25b8fd652f75e0377095a1ba51d51f3edd24174f1051e3947363f02"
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
