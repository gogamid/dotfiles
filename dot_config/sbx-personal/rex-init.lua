-- Rex server config for sandboxes only (Mac keeps ~/.config/rex to itself).
-- Linked to ~/.config/rex/init.lua by the personal kit's startup step.
-- Purpose: resume long-running agent panes after a sandbox restart.
-- Detect rules only — OpenCode has no native OSC 7577 resume yet.

-- Plain OpenCode: resume the last session of the pane's project.
rex.set("resume.trust.opencode_detect", {
	command = { "opencode" },
	run = { "opencode", "-c" },
	detect = true,
})

rex.set("resume.trust.opencode_continued", {
	command = { "opencode", "-c" },
	detect = true,
})

-- nexus-addon (`ai <flow> <ID>`): the CLI reopens the saved opencode session
-- from .nexus-addon/<ID>/state.json, so re-running it resumes the flow.
rex.set("resume.trust.nexus_addon", {
	command = {
		"node",
		".opencode/nexus-addon/nexus-addon.ts",
		{ "refine-story", "implement", "refine-epic" },
		rex.match.name,
	},
	flags = {
		["--wt"] = "keep",
		["--worktree"] = "keep",
		["--token-limit"] = { "keep", values = 1 },
	},
	dir = "/Users/gamidli/work/lidl-wawi",
	detect = true,
})

-- free-style: only a FREE-* booking reopens an existing session. Story and
-- project IDs are excluded on purpose — re-running those starts a NEW session.
rex.set("resume.trust.nexus_addon_free", {
	command = {
		"node",
		".opencode/nexus-addon/nexus-addon.ts",
		"free-style",
		rex.match.name { prefix = "FREE-" },
	},
	flags = {
		["--wt"] = "keep",
		["--worktree"] = "keep",
		["--token-limit"] = { "keep", values = 1 },
	},
	dir = "/Users/gamidli/work/lidl-wawi",
	detect = true,
})
