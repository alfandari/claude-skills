#!/usr/bin/env bash
set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

SKILLS_DIR="$HOME/.claude/skills"
AGENTS_DIR="$HOME/.claude/agents"

echo "Installing AI Marketing Suite for Claude Code..."

# Install main market skill
mkdir -p "$SKILLS_DIR/market"
cp "$SCRIPT_DIR/market/SKILL.md" "$SKILLS_DIR/market/SKILL.md"

# Install sub-skills
for skill_dir in "$SCRIPT_DIR/skills"/*/; do
    skill_name="$(basename "$skill_dir")"
    mkdir -p "$SKILLS_DIR/$skill_name"
    cp "$skill_dir/SKILL.md" "$SKILLS_DIR/$skill_name/SKILL.md"
done

# Install agents
mkdir -p "$AGENTS_DIR"
for agent_file in "$SCRIPT_DIR/agents"/*.md; do
    cp "$agent_file" "$AGENTS_DIR/$(basename "$agent_file")"
done

echo ""
echo "Installation complete!"
echo ""
echo "Skills installed to: $SKILLS_DIR"
echo "Agents installed to: $AGENTS_DIR"
echo ""
echo "Available commands:"
echo "  /market audit <url>       Full marketing audit"
echo "  /market copy <url>        Generate optimized copy"
echo "  /market emails <topic>    Email sequence generator"
echo "  /market social <topic>    30-day social calendar"
echo "  /market ads <url>         Ad creative and copy"
echo "  /market funnel <url>      Sales funnel analysis"
echo "  /market competitors <url> Competitive intelligence"
echo "  /market landing <url>     Landing page CRO"
echo "  /market launch <product>  Launch playbook"
echo "  /market proposal <client> Client proposal"
echo "  /market report <url>      Marketing report (Markdown)"
echo "  /market report-pdf <url>  Marketing report (PDF)"
echo "  /market seo <url>         SEO content audit"
echo "  /market brand <url>       Brand voice analysis"
