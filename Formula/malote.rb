# Made by malote's release (scripts/formula.sh in thiagodmont/malote). Don't edit: the next release replaces it.
class Malote < Formula
  desc "Back up Gmail to your computer, encrypted, and search it offline"
  homepage "https://github.com/thiagodmont/malote"
  version "0.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/thiagodmont/malote/releases/download/v0.3.0/malote-0.3.0-aarch64-apple-darwin.tar.gz"
      sha256 "c99db11d69599e712672ae306f77acbd36c4caf602544ca6a7c36b25b3176e0b"
    end
    on_intel do
      url "https://github.com/thiagodmont/malote/releases/download/v0.3.0/malote-0.3.0-x86_64-apple-darwin.tar.gz"
      sha256 "6c0476e4b0fdafc22f615b1c7528bac01e6ee1828830347fbd73795ca4977a76"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/thiagodmont/malote/releases/download/v0.3.0/malote-0.3.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "1823e83bcdb023962938cccbd67e0bdcf5b109823bf72a92e13f4b773fa5ad1a"
    end
    on_intel do
      url "https://github.com/thiagodmont/malote/releases/download/v0.3.0/malote-0.3.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "fbdf2a055d28d9bba9619f14103fcd1a8cf538fe0fdc9ae51e41868c1661fc94"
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
      Your mail is kept in ~/malote. Uninstalling malote does not remove it.
    EOS
  end

  test do
    assert_equal "malote #{version}", shell_output("#{bin}/malote --version").strip
    ENV["MALOTE_DIR"] = testpath/"mail"
    assert_match "malote auth login", shell_output("#{bin}/malote search invoice 2>&1", 4)
  end
end
