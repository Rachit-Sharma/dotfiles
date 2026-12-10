local ls = require("luasnip")

ls.config.set_config({
	updateevents = "TextChanged,TextChangedI",
})

ls.filetype_extend("javascript", { "jsdoc" })
ls.filetype_extend("typescript", { "tsdoc" })
ls.filetype_extend("lua", { "luadoc" })
ls.filetype_extend("python", { "pydoc" })
ls.filetype_extend("rust", { "rustdoc" })
ls.filetype_extend("java", { "javadoc" })
ls.filetype_extend("c", { "cdoc" })
ls.filetype_extend("cpp", { "cppdoc" })
ls.filetype_extend("php", { "phpdoc" })
ls.filetype_extend("sh", { "shelldoc" })

require("luasnip.loaders.from_vscode").lazy_load()
