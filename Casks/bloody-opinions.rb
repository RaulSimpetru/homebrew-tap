cask "bloody-opinions" do
  version "0.2.0"
  sha256 "139a3ee2d807ea6f17e2e63f51709aebaf806d3702c919514cb8b1979389ca9f"

  url "https://github.com/RaulSimpetru/bloody-opinions/releases/download/v#{version}/Bloody-Opinions-mac.dmg",
      verified: "github.com/RaulSimpetru/bloody-opinions/"
  name "Bloody Opinions"
  desc "Keeps what coding agents asked you, and what you answered, in one tree"
  homepage "https://simpetru.com/bloody-opinions/"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Bloody Opinions.app"
  binary "#{appdir}/Bloody Opinions.app/Contents/MacOS/opinions"

  # The skill for Claude and Codex. A link or folder that is already there stays.
  postflight_steps do
    if_path_exists ".claude", base: :home do
      unless_path_exists ".claude/skills/recording-decisions", base: :home do
        mkdir_p ".claude/skills", base: :home
        symlink "Bloody Opinions.app/Contents/Resources/recording-decisions", ".claude/skills/recording-decisions",
                source_base: :appdir, target_base: :home, remove_on_uninstall: true
      end
    end
    if_path_exists ".codex", base: :home do
      unless_path_exists ".codex/skills/recording-decisions", base: :home do
        mkdir_p ".codex/skills", base: :home
        symlink "Bloody Opinions.app/Contents/Resources/recording-decisions", ".codex/skills/recording-decisions",
                source_base: :appdir, target_base: :home, remove_on_uninstall: true
      end
    end
  end

  zap trash: "~/Library/Application Support/Bloody Opinions"
end
