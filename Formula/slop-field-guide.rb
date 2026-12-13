class SlopFieldGuide < Formula
  desc "Visual reference, CLI, and MCP server for 46 AI slop patterns"
  homepage "https://cgutier.github.io/slop-field-guide/"
  url "https://github.com/cgutier/slop-field-guide/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "0093b1337d5cf9e68de0154c165a22ebd58857273462f98ba182849f5f05f532"
  license "MIT"

  uses_from_macos "python"

  def install
    if OS.mac?
      system "zsh", "mac/build.sh", "--no-install"
      prefix.install "build/Slop Field Guide.app"
    end

    libexec.install "bin", "data", "fonts", "specimens",
                    "index.html", "app.js", "styles.css", "data.js", "LEXICON.md"
    bin.install_symlink libexec/"bin/slop"
  end

  def caveats
    lines = []
    if OS.mac?
      lines << <<~EOS
        To add the native Mac app to ~/Applications (for Spotlight and `slop open`):
          mkdir -p ~/Applications
          ln -sf "#{opt_prefix}/Slop Field Guide.app" ~/Applications/
      EOS
    end
    lines << <<~EOS
      To register the MCP server in Claude Code:
        claude mcp add --scope user slop-field-guide -- #{opt_bin}/slop mcp
    EOS
    lines.join("\n")
  end

  test do
    assert_match "eyebrows", shell_output("#{bin}/slop list -g ornaments")
    assert_match version.to_s, shell_output("#{bin}/slop --version")
  end
end
