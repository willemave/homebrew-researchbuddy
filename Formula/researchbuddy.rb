class Researchbuddy < Formula
  desc "Concurrent Rust deep-research CLI with multi-lane search and cited synthesis"
  homepage "https://github.com/willemave/researchbuddy"
  url "https://github.com/willemave/researchbuddy/archive/refs/tags/v0.2.0.tar.gz"
  sha256 "d4e769b9d115e9f34bcf3a989e5c8835a8529064118e6f3207a2259ba44d0dcd"

  depends_on "cmake" => :build
  depends_on "rust" => :build
  depends_on "ffmpeg"

  def install
    system "cargo", "install", *std_cargo_args
    pkgshare.install "skills"
    pkgshare.install "docs"
  end

  def caveats
    <<~EOS
      Runtime setup:
        - Install and authenticate codex (`codex login`) or set AGENT_EXEC_PATH=claude
        - Set EXA_API_KEY, TAVILY_API_KEY, or FIRECRAWL_API_KEY in ~/.researchbuddy/.env or process env
        - ResearchBuddy also auto-loads search keys from ~/.hermes/.env and ~/.openclaw/openclaw.json
        - Run `researchbuddy doctor` before first use
        - Start a run with an explicit domain:
            researchbuddy start "<prompt>" --domain <services|product|dining|tech|science|business|general> --json

      Bundled research skill:
        #{opt_pkgshare}/skills/research
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/researchbuddy --version")
    assert_match "ResearchBuddy", shell_output("#{bin}/researchbuddy --help")
    assert_path_exists pkgshare/"skills/research/SKILL.md"
    ENV["RESEARCHBUDDY_HOME"] = testpath/".researchbuddy"
    assert_equal "[]", shell_output("#{bin}/researchbuddy list --json").strip
  end
end
