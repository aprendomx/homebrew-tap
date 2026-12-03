# Fórmula generada por deploy/homebrew/render.sh en cada release; no editar en el tap.
class Splitstream < Formula
  desc "Retransmite una señal RTMP de OBS a varias plataformas a la vez"
  homepage "https://github.com/aprendomx/splitstream"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/aprendomx/splitstream/releases/download/v1.2.4/splitstream-v1.2.4-macos-apple-silicon.tar.gz"
      sha256 "3618b844be72c3ffc3988c68899a3b81954a207c23ea58c15a1930817fe9de51"
    end
    on_intel do
      url "https://github.com/aprendomx/splitstream/releases/download/v1.2.4/splitstream-v1.2.4-macos-intel.tar.gz"
      sha256 "c0dcde1facac0fa27d18b6e0985d0216d61a45b5f7694043e58a7921fbbd1f96"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/aprendomx/splitstream/releases/download/v1.2.4/splitstream-v1.2.4-linux-arm64.tar.gz"
      sha256 "b8d887a2ab051973794b7a142b158528c6ff7e93ecaaf5a01d1b3219faec8ffd"
    end
    on_intel do
      url "https://github.com/aprendomx/splitstream/releases/download/v1.2.4/splitstream-v1.2.4-linux-x86_64.tar.gz"
      sha256 "fbc9391ce94d27861d38db7232eb8f863b1b3097c0a9322dc6eeb6644314e09b"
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
