# Fórmula generada por deploy/homebrew/render.sh en cada release; no editar en el tap.
class Splitstream < Formula
  desc "Retransmite una señal RTMP de OBS a varias plataformas a la vez"
  homepage "https://github.com/aprendomx/splitstream"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/aprendomx/splitstream/releases/download/v1.2.3/splitstream-v1.2.3-macos-apple-silicon.tar.gz"
      sha256 "47aedcc7b75f99d39a79d02ae0c4875147b731cbb57037d23d5fb0dad5ac31c0"
    end
    on_intel do
      url "https://github.com/aprendomx/splitstream/releases/download/v1.2.3/splitstream-v1.2.3-macos-intel.tar.gz"
      sha256 "2d5f6d8c754001165cb48328ad25e92aa26320f6f12bd7e9bb698e4b0de8dbb8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/aprendomx/splitstream/releases/download/v1.2.3/splitstream-v1.2.3-linux-arm64.tar.gz"
      sha256 "18a847cf01023224e9fd171a78db6995158b87ee8b6ca35d5ae11a8e5e408bb6"
    end
    on_intel do
      url "https://github.com/aprendomx/splitstream/releases/download/v1.2.3/splitstream-v1.2.3-linux-x86_64.tar.gz"
      sha256 "6ac57994c0f7d64dfd7eb7a7fe789ece3fa8990fbea5600df72797ed3e7e1613"
    end
  end

  def install
    bin.install "splitstream"
    doc.install "manual-de-usuario.md" if File.exist?("manual-de-usuario.md")
  end

  # `brew services start splitstream`: la base y la clave en var/splitstream, el log en var/log.
  service do
    run [opt_bin/"splitstream"]
    keep_alive true
    working_dir var/"splitstream"
    environment_variables SPLITSTREAM_DB_PATH: var/"splitstream/splitstream.db"
    log_path var/"log/splitstream.log"
    error_log_path var/"log/splitstream.log"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/splitstream -version")
  end
end
