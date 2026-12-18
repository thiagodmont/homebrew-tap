# typed: strict
# frozen_string_literal: true

# Made by Towerline's release (scripts/build.ts in thiagodmont/towerline). Don't edit: the next release replaces it.
class Towerline < Formula
  desc "One queue for every project's CI jobs"
  homepage "https://github.com/thiagodmont/towerline"
  version "0.16.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/thiagodmont/towerline/releases/download/v0.16.0/towerline-0.16.0-darwin-arm64.tar.gz"
      sha256 "bbe452cb321d3d9e9454493154543d4e4f0a365477db4380ffe1a2787a62dad1"
    end
    on_intel do
      url "https://github.com/thiagodmont/towerline/releases/download/v0.16.0/towerline-0.16.0-darwin-x64.tar.gz"
      sha256 "9a9cc491898aae219656791a9af41399bca7ec1ebd22c128ac54032b0d008852"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/thiagodmont/towerline/releases/download/v0.16.0/towerline-0.16.0-linux-arm64.tar.gz"
      sha256 "8f592f5e2307c8b4decb2e1c23d226b951629549b2299a0f6cafeff15fc3c341"
    end
    on_intel do
      url "https://github.com/thiagodmont/towerline/releases/download/v0.16.0/towerline-0.16.0-linux-x64.tar.gz"
      sha256 "708737ea74235fe9b3ec13d3a3d873de690ebcad8a3b85c299ccd0f24a06055f"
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
