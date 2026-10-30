local ls = require("luasnip")

local s = ls.snippet
local sn = ls.snippet_node
local t = ls.text_node
local i = ls.insert_node
local f = ls.function_node
local c = ls.choice_node
local d = ls.dynamic_node
local r = ls.restore_node
local l = require("luasnip.extras").lambda
local rep = require("luasnip.extras").rep
local p = require("luasnip.extras").partial
local m = require("luasnip.extras").match
local n = require("luasnip.extras").nonempty
local dl = require("luasnip.extras").dynamic_lambda
local fmt = require("luasnip.extras.fmt").fmt
local fmta = require("luasnip.extras.fmt").fmta
local types = require("luasnip.util.types")
local conds = require("luasnip.extras.conditions")
local conds_expand = require("luasnip.extras.conditions.expand")

ls.setup()

local function copy(args)
    return args[1]
end

vim.keymap.set({"i"}, "<C-K>", function() ls.expand() end, {silent = true})
vim.keymap.set({"i", "s"}, "<C-L>", function() ls.jump( 1) end, {silent = true})
vim.keymap.set({"i", "s"}, "<C-J>", function() ls.jump(-1) end, {silent = true})

ls.add_snippets("typescriptreact", {
    s("mc", {
        t({
            "import {",
                "\tcreateRef, makeRef, createSignal, waitFor, waitUntil, Vector2, Color, range, DEFAULT,",
                "\tall, sequence, chain,",
                "\teaseOutCubic, easeInOutCubic, easeInCubic, easeInOutSine,",
                "\tdeepLerp,",
            "} from '@motion-canvas/core'",
            "import {",
                "\tmakeScene2D,",
                "\tCircle, Node, Line, Layout, Rect, Code, Txt, Latex, Video, Img,",
                "\tCode, LezerHighlighter, lines, word, replace, remove,",
            "} from '@motion-canvas/2d'",
            "",
            "import {parser} from '@lezer/cpp';",
            "Code.defaultHighlighter = new LezerHighlighter(parser, catppuccin);",
            "",
            "import {catppuccin, Colors, mocha, c} from '../presets/consts'",
            "import {slideIn, slideOut} from '../presets/anims'",
            "import {radians, degrees, dynamicWidth, tipOf} from '../utils/math'",
            "",
            "const jbmnf = 'JetBrainsMono Nerd Font'",
            "const jbm = 'JetBrains Mono'",
            "",
            "export default makeScene2D(function* (view) {",
            "",
                "\tview.add(",
                    "\t\t<>",
                    "\t\t</>",
                "\t)",
            "",
                "\tyield* waitFor(10)",
            "})",
        }),
    }),

    s("af", {
        t("() => ")
    }),

    s("ref", {
        t("const "), i(1), t(" = createRef<"), i(2), t(">()")
    }),

    s("sig", {
        t("const "), i(1), t(" = createSignal("), i(2, "0"), t(")")
    }),

    s("w", {
        t("yield* waitUntil(\""), i(1), t("\")")
    }),

    s("y", {
        t("yield* "), i(1)
    }),

    s("ya", {
        t({"yield* all(", "\t"}), i(1), t({"", ")"})
    }),

    s("ys", {
        t({"yield* sequence(", "\t"}), i(1), t({",", "\t"}), i(2), t({"", ")"})
    }),

    s("sin", {
        t("slideIn("), i(1), t(", \""), i(2, "up"), t("\", "), i(3, "100"), t(", "), i(4, "1"), t(")")
    }),
})


ls.add_snippets("typescript", {
    s("sa", {
        t("import s"), i(1), t("_"), i(2), t(" from './scenes/"), f(copy, 1), t("_"), f(copy, 2), t({"?scene'", ""}),
        t("import a"), f(copy, 1), t("_"), f(copy, 2), t(" from '/audio/"), f(copy, 1), t("_"), f(copy, 2), t(".mp3'"),
    }),
})
