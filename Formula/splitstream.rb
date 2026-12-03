# Fórmula generada por deploy/homebrew/render.sh en cada release; no editar en el tap.
class Splitstream < Formula
  desc "Retransmite una señal RTMP de OBS a varias plataformas a la vez"
  homepage "https://github.com/aprendomx/splitstream"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/aprendomx/splitstream/releases/download/v1.2.5/splitstream-v1.2.5-macos-apple-silicon.tar.gz"
      sha256 "064da6eb089f6f201e357f3ce403e5f0fe185211d022aa91e619798af6f4178f"
    end
    on_intel do
      url "https://github.com/aprendomx/splitstream/releases/download/v1.2.5/splitstream-v1.2.5-macos-intel.tar.gz"
      sha256 "f49ec9481ad32441842b35d3aec4e6af3dd26a952f0180b54c9016b3143880a5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/aprendomx/splitstream/releases/download/v1.2.5/splitstream-v1.2.5-linux-arm64.tar.gz"
      sha256 "5a9113cdea80ce61019baf84716867258e890aa7c3439c8c88cb063d478f70bf"
    end
    on_intel do
      url "https://github.com/aprendomx/splitstream/releases/download/v1.2.5/splitstream-v1.2.5-linux-x86_64.tar.gz"
      sha256 "19244e4b6b21dde434037582533ae5d1387769615c0a8e60bc97f048ad1034fc"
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
