local M = {}

local function jdk_home(version)
	return ("/Library/Java/JavaVirtualMachines/amazon-corretto-%d.jdk/Contents/Home"):format(version)
end

-- Gradle can only run on Java 25 from 9.1, so older wrappers stay on 21
local function gradle_java_home(root_dir)
	local f = root_dir and io.open(root_dir .. "/gradle/wrapper/gradle-wrapper.properties")
	if not f then
		return jdk_home(21)
	end
	local major, minor = f:read("*a"):match("gradle%-(%d+)%.(%d+)")
	f:close()
	major, minor = tonumber(major), tonumber(minor)
	if major and (major > 9 or (major == 9 and minor >= 1)) then
		return jdk_home(25)
	end
	return jdk_home(21)
end

function M:setup()
	-- not gradlew: some repos have stray copies in subfolders
	local root_dir = require("jdtls.setup").find_root({ "settings.gradle", "settings.gradle.kts", "mvnw", ".git" })
	local project_name = vim.fn.fnamemodify(vim.fn.getcwd(), ":p:h:t")
	local workspace_dir = vim.fn.expand("~/jdtls_data/") .. project_name -- can change to preferred folder
	local java = "/Library/Java/JavaVirtualMachines/amazon-corretto-21.jdk/Contents/Home/bin/java" -- or '/path/to/java21_or_newer/bin/java'
	-- depends on if `java` is in your $PATH env variable and if it points to the right version.
	local mason_jdtls = vim.fn.stdpath("data") .. "/mason/packages/jdtls"
	local eclipse_jdtls_jar = mason_jdtls .. "/plugins/org.eclipse.equinox.launcher_1.7.0.v20250519-0528.jar"
	local eclipse_jdtls_config = mason_jdtls .. "/config_mac_arm/"
	local settings = {
		java = {
			import = {
				gradle = {
					java = { home = gradle_java_home(root_dir) },
				},
			},
			configuration = {
				runtimes = {
					{ name = "JavaSE-17", path = jdk_home(17) },
					{ name = "JavaSE-21", path = jdk_home(21) },
					{ name = "JavaSE-25", path = jdk_home(25) },
				},
			},
		},
	}
	local config = {
		-- The command that starts the language server
		-- See: https://github.com/eclipse/eclipse.jdt.ls#running-from-the-command-line
		cmd = {

			-- 💀
			java,

			"-Declipse.application=org.eclipse.jdt.ls.core.id1",
			"-Dosgi.bundles.defaultStartLevel=4",
			"-Declipse.product=org.eclipse.jdt.ls.core.product",
			"-Dlog.protocol=true",
			"-Dlog.level=ALL",
			"-Xmx1g",
			"--add-modules=ALL-SYSTEM",
			"--add-opens",
			"java.base/java.util=ALL-UNNAMED",
			"--add-opens",
			"java.base/java.lang=ALL-UNNAMED",

			"-jar",
			eclipse_jdtls_jar,

			"-configuration",
			eclipse_jdtls_config,

			-- 💀
			-- See `data directory configuration` section in the README
			"-data",
			workspace_dir,
		},

		-- 💀
		-- This is the default if not provided, you can remove it. Or adjust as needed.
		-- One dedicated LSP server & client will be started per unique root_dir
		root_dir = root_dir,

		-- Here you can configure eclipse.jdt.ls specific settings
		-- See https://github.com/eclipse/eclipse.jdt.ls/wiki/Running-the-JAVA-LS-server-from-the-command-line#initialize-request
		-- for a list of options
		settings = settings,

		-- Language server `initializationOptions`
		-- You need to extend the `bundles` with paths to jar files
		-- if you want to use additional eclipse.jdt.ls plugins.
		--
		-- See https://github.com/mfussenegger/nvim-jdtls#java-debug-installation
		--
		-- If you don't plan on using the debugger or other eclipse.jdt.ls plugins you can remove this
		init_options = {
			bundles = {},
			-- jdtls only applies these before the first Gradle import when sent at initialize
			settings = settings,
		},
	}
	-- This starts a new client & server,
	-- or attaches to an existing client & server depending on the `root_dir`.
	require("jdtls").start_or_attach(config)
end

return M
