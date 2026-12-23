# typed: strict
# frozen_string_literal: true

# Made by Towerline's release (scripts/build.ts in thiagodmont/towerline). Don't edit: the next release replaces it.
class Towerline < Formula
  desc "One queue for every project's CI jobs"
  homepage "https://github.com/thiagodmont/towerline"
  version "0.26.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/thiagodmont/towerline/releases/download/v0.26.0/towerline-0.26.0-darwin-arm64.tar.gz"
      sha256 "c11f3c877bdea558bfb3896f1e5eff568707e1ba6666e6c721d793d654596973"
    end
    on_intel do
      url "https://github.com/thiagodmont/towerline/releases/download/v0.26.0/towerline-0.26.0-darwin-x64.tar.gz"
      sha256 "ee76c880f81cbed528784004147f16858b051dbfda6b072615f0e603a3781dec"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/thiagodmont/towerline/releases/download/v0.26.0/towerline-0.26.0-linux-arm64.tar.gz"
      sha256 "89f68dc2b236b130be03d086c92fca50e3ba7541c45d309f0e6a0883b756fafc"
    end
    on_intel do
      url "https://github.com/thiagodmont/towerline/releases/download/v0.26.0/towerline-0.26.0-linux-x64.tar.gz"
      sha256 "9ced497dbb7b16a9649a52580edc23a6fbf3a90233326976a953e01084cdaa84"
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
