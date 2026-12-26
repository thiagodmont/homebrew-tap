# typed: strict
# frozen_string_literal: true

# Made by Towerline's release (scripts/build.ts in thiagodmont/towerline). Don't edit: the next release replaces it.
class Towerline < Formula
  desc "One queue for every project's CI jobs"
  homepage "https://github.com/thiagodmont/towerline"
  version "0.30.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/thiagodmont/towerline/releases/download/v0.30.0/towerline-0.30.0-darwin-arm64.tar.gz"
      sha256 "43fd11aaaa80977becf02265c2a19629791d8bec6e060b7c1cbf897894b9399b"
    end
    on_intel do
      url "https://github.com/thiagodmont/towerline/releases/download/v0.30.0/towerline-0.30.0-darwin-x64.tar.gz"
      sha256 "bbf523f1cbc94d2f87d50d25797030d620b51ccfbe7f6c60b29504ddee46e72d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/thiagodmont/towerline/releases/download/v0.30.0/towerline-0.30.0-linux-arm64.tar.gz"
      sha256 "f59a622e4ea8255171756109324dc600aed024cc805073f55cf92f1c0d327ff4"
    end
    on_intel do
      url "https://github.com/thiagodmont/towerline/releases/download/v0.30.0/towerline-0.30.0-linux-x64.tar.gz"
      sha256 "6b3bde43bb521cf30f3d73572c273149d56f37827f9d08fe8088ddce7973e3d2"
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
