# Fórmula generada por deploy/homebrew/render.sh en cada release; no editar en el tap.
class Splitstream < Formula
  desc "Retransmite una señal RTMP de OBS a varias plataformas a la vez"
  homepage "https://github.com/aprendomx/splitstream"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/aprendomx/splitstream/releases/download/v1.2.2/splitstream-v1.2.2-macos-apple-silicon.tar.gz"
      sha256 "1ef599c3c65ad951ea46fd6d81c6150272dd25c6f8c6f336dbee0d07c215a0e7"
    end
    on_intel do
      url "https://github.com/aprendomx/splitstream/releases/download/v1.2.2/splitstream-v1.2.2-macos-intel.tar.gz"
      sha256 "58d96d658276200b8d33d4f8b35365f6ce40e04b5f7d74e116002bfc3e0d05d7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/aprendomx/splitstream/releases/download/v1.2.2/splitstream-v1.2.2-linux-arm64.tar.gz"
      sha256 "ed7fe37f7660741841a9a50d2f343ed6bb2cf20ff86c40faf7d0119502ba4fea"
    end
    on_intel do
      url "https://github.com/aprendomx/splitstream/releases/download/v1.2.2/splitstream-v1.2.2-linux-x86_64.tar.gz"
      sha256 "148296c87d6ac46c336413f39c5741aeb454c9423506856fe3223f21c157c4eb"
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
