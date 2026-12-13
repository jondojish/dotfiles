local M = {}

local GRADLE_MODULES = vim.fn.expand("~/.gradle/caches/modules-2/files-2.1")

-- Step definition libraries that ship as jars; the language server can only index source files on disk
local LIBRARIES = {
	{ group = "uk.co.capitalone.services.pickle", artifact = "pickle-steps" },
}

M.library_glue_dir = vim.fn.stdpath("cache") .. "/cucumber-glue"

-- Gradle cache layout: <group>/<artifact>/<version>/<sha1>/<artifact>-<version>-sources.jar
local function version_of(jar)
	return vim.fs.basename(vim.fs.dirname(vim.fs.dirname(jar)))
end

local function newest_sources_jar(library)
	local pattern = table.concat({
		GRADLE_MODULES,
		library.group,
		library.artifact,
		"*",
		"*",
		library.artifact .. "-*-sources.jar",
	}, "/")
	local newest
	for _, jar in ipairs(vim.fn.glob(pattern, false, true)) do
		local version = vim.version.parse(version_of(jar), { strict = false })
		if version and (not newest or vim.version.gt(version, newest.version)) then
			newest = { jar = jar, version = version }
		end
	end
	return newest and newest.jar
end

-- Keeps one unpacked version per library so steps are not reported as ambiguous
function M.sync_library_glue()
	for _, library in ipairs(LIBRARIES) do
		local jar = newest_sources_jar(library)
		local target = jar and ("%s/%s-%s"):format(M.library_glue_dir, library.artifact, version_of(jar))
		if target and vim.fn.isdirectory(target) == 0 then
			for _, stale in ipairs(vim.fn.glob(("%s/%s-*"):format(M.library_glue_dir, library.artifact), false, true)) do
				vim.fs.rm(stale, { recursive = true, force = true })
			end
			local partial = target .. ".partial"
			vim.fn.mkdir(partial, "p")
			if vim.system({ "unzip", "-q", "-o", jar, "-d", partial }):wait().code == 0 then
				vim.uv.fs_rename(partial, target)
			end
		end
	end
end

return M
