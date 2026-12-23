# Made by malote's release (scripts/formula.sh in thiagodmont/malote). Don't edit: the next release replaces it.
class Malote < Formula
  desc "Back up Gmail to your computer, encrypted, and search it offline"
  homepage "https://github.com/thiagodmont/malote"
  version "0.4.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/thiagodmont/malote/releases/download/v0.4.0/malote-0.4.0-aarch64-apple-darwin.tar.gz"
      sha256 "56506ae3ba99bc1351d4285b19991c3bd81586451e8ce4cb66ff8ea0479131db"
    end
    on_intel do
      url "https://github.com/thiagodmont/malote/releases/download/v0.4.0/malote-0.4.0-x86_64-apple-darwin.tar.gz"
      sha256 "3a624b554762a794e0e66a80ea8e1954b5f2ed1491b44a2b0bb9cecee4f056fd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/thiagodmont/malote/releases/download/v0.4.0/malote-0.4.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "47f40f030b7b181607580beb5e1ae03a96421adb076d46b1841744529178ba3e"
    end
    on_intel do
      url "https://github.com/thiagodmont/malote/releases/download/v0.4.0/malote-0.4.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3e1b11f464aa0703e52902a3f35173d7dd1e8a9c67c5b617d75cac84f83b768b"
    end
  end

  def install
    bin.install "malote"
    doc.install "THIRD-PARTY-LICENSES.txt"
  end

  service do
    run [opt_bin/"malote", "sync"]
    run_type :cron
    cron "0 9 * * *"
    run_at_load false
    environment_variables MALOTE_NO_TOUCH_ID: "1"
    log_path var/"log/malote.log"
    error_log_path var/"log/malote.log"
  end

  def caveats
    <<~EOS
      Start with an app password from https://myaccount.google.com/apppasswords
        malote auth login
        malote sync
      On a Mac, to sync every day at 9:00, or when it next wakes up:
        brew services start malote
      Your mail is kept in ~/malote, or where 'malote vault move' puts it. Uninstalling malote does not remove it.
    EOS
  end

  test do
    assert_equal "malote #{version}", shell_output("#{bin}/malote --version").strip
    ENV["MALOTE_DIR"] = testpath/"mail"
    assert_match "malote auth login", shell_output("#{bin}/malote search invoice 2>&1", 4)
  end
end
