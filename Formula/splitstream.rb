# Fórmula generada por deploy/homebrew/render.sh en cada release; no editar en el tap.
class Splitstream < Formula
  desc "Retransmite una señal RTMP de OBS a varias plataformas a la vez"
  homepage "https://github.com/aprendomx/splitstream"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/aprendomx/splitstream/releases/download/v1.2.0/splitstream-v1.2.0-macos-apple-silicon.tar.gz"
      sha256 "376da383fa27f8a0b6876d5e160e641247b14a9fffa9951d3d4c1d59687d53b4"
    end
    on_intel do
      url "https://github.com/aprendomx/splitstream/releases/download/v1.2.0/splitstream-v1.2.0-macos-intel.tar.gz"
      sha256 "3d7540c00876b2bbcd9b16c610b5e0d058c7ac8bb14d973b44e40cd64d523083"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/aprendomx/splitstream/releases/download/v1.2.0/splitstream-v1.2.0-linux-arm64.tar.gz"
      sha256 "428a761056ed9974e46d19d944e8a8d12003685ce1ca5f89706d854f76698895"
    end
    on_intel do
      url "https://github.com/aprendomx/splitstream/releases/download/v1.2.0/splitstream-v1.2.0-linux-x86_64.tar.gz"
      sha256 "741eb65aff63b33870c9fc2fdd2f1f7e65249e66384846cba86fd1628f57704b"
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
