class ZedevSkill < Formula
  desc "Cross-agent skill and pre-flight store/web audit CLI for AI coding agents"
  homepage "https://github.com/eemirhanzeyrek/zedev-skill"
  url "https://github.com/eemirhanzeyrek/zedev-skill/archive/refs/tags/v1.10.0.tar.gz"
  version "1.10.0"
  sha256 "554768b7ada2abbad64983cc57093acaeb38d21c9365b090f40f4160192afa94"
  license "MIT"

  depends_on "node"

  def install
    libexec.install "SKILL.md", "references", "scripts", "install.sh"
    chmod 0755, libexec/"install.sh"
    Dir[libexec/"scripts/*.mjs"].each { |f| chmod 0755, f }

    if File.exist?("bin/zedev-skill")
      libexec.install "bin"
      chmod 0755, libexec/"bin/zedev-skill"
      (bin/"zedev-skill").write_env_script libexec/"bin/zedev-skill",
        ZEDEV_SKILL_DIR:     libexec,
        ZEDEV_SKILL_VERSION: version.to_s
    else
      (bin/"zedev-skill").write <<~EOS
        #!/usr/bin/env bash
        set -euo pipefail
        SKILL_DIR="#{libexec}"
        case "${1:-}" in
          -v|--version) echo "zedev-skill #{version}" ;;
          detect) shift; exec node "$SKILL_DIR/scripts/detect-project.mjs" "$@" ;;
          audit) shift; exec node "$SKILL_DIR/scripts/preflight-audit.mjs" "$@" ;;
          install) shift; exec "$SKILL_DIR/install.sh" "$@" ;;
          uninstall) shift; exec "$SKILL_DIR/install.sh" --uninstall "$@" ;;
          path) echo "$SKILL_DIR" ;;
          *) echo "Usage: zedev-skill <detect|audit|install|uninstall|path|--version>" ;;
        esac
      EOS
    end
  end

  def caveats
    <<~EOS
      To install zedev-skill into your AI coding agents (Claude Code, Codex, Antigravity, Copilot), run:
        zedev-skill install all
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/zedev-skill --version")
  end
end
