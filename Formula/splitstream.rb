# Fórmula generada por deploy/homebrew/render.sh en cada release; no editar en el tap.
class Splitstream < Formula
  desc "Retransmite una señal RTMP de OBS a varias plataformas a la vez"
  homepage "https://github.com/aprendomx/splitstream"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/aprendomx/splitstream/releases/download/v1.2.1/splitstream-v1.2.1-macos-apple-silicon.tar.gz"
      sha256 "c88863415af9ab8bc856be698f5846138e4731b2fdae751a17b7a792d4bfc3e6"
    end
    on_intel do
      url "https://github.com/aprendomx/splitstream/releases/download/v1.2.1/splitstream-v1.2.1-macos-intel.tar.gz"
      sha256 "b24aa5c15fb75cc818f6a8c95b7c303485f4fde7362c357f4f9f2e85e299535b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/aprendomx/splitstream/releases/download/v1.2.1/splitstream-v1.2.1-linux-arm64.tar.gz"
      sha256 "e39af0aa027113655c6db2eea7feb38ccbbad18eb217a3c17fcd4f945d565fc2"
    end
    on_intel do
      url "https://github.com/aprendomx/splitstream/releases/download/v1.2.1/splitstream-v1.2.1-linux-x86_64.tar.gz"
      sha256 "91dbe90769d8fada8679f924f379f12dba678eee530b4a242c17d2d9b1ae5f47"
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
