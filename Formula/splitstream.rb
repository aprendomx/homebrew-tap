# Fórmula generada por deploy/homebrew/render.sh en cada release; no editar en el tap.
class Splitstream < Formula
  desc "Retransmite una señal RTMP de OBS a varias plataformas a la vez"
  homepage "https://github.com/aprendomx/splitstream"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/aprendomx/splitstream/releases/download/v1.2.6/splitstream-v1.2.6-macos-apple-silicon.tar.gz"
      sha256 "a2879cdfaa3d0bbdef458cc12e969dc788f80556873ae07cc664e6415cec2969"
    end
    on_intel do
      url "https://github.com/aprendomx/splitstream/releases/download/v1.2.6/splitstream-v1.2.6-macos-intel.tar.gz"
      sha256 "35c87c8f3e63cd136da4bced6ea55781e109808eb5d249ff038189237a8230b5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/aprendomx/splitstream/releases/download/v1.2.6/splitstream-v1.2.6-linux-arm64.tar.gz"
      sha256 "ab2499a0e4f0f83c3d735f0e40386f03a1b6b62235f266e7b821be7d86bbb6af"
    end
    on_intel do
      url "https://github.com/aprendomx/splitstream/releases/download/v1.2.6/splitstream-v1.2.6-linux-x86_64.tar.gz"
      sha256 "e7f4e06931482ae830af486c603c0324e8220f138d53603d1da4b4ac06346552"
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
    # launchd arranca el servicio con un PATH mínimo: sin el de Homebrew, la fuente por URL
    # no encuentra ffmpeg ni yt-dlp, y yt-dlp no encuentra deno.
    environment_variables PATH:                std_service_path_env,
                          SPLITSTREAM_DB_PATH: var/"splitstream/splitstream.db"
    log_path var/"log/splitstream.log"
    error_log_path var/"log/splitstream.log"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/splitstream -version")
  end
end
