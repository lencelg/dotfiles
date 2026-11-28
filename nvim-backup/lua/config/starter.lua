local starter = require("mini.starter")

-----------------------------------------------------------
-- Recent projects
-----------------------------------------------------------

local project_file = vim.fn.stdpath("state") .. "/recent_projects.json"
local max_projects = 8

local function read_projects()
    local file = io.open(project_file, "r")
    if not file then
        return {}
    end

    local content = file:read("*a")
    file:close()

    local ok, projects = pcall(vim.json.decode, content)
    if not ok or type(projects) ~= "table" then
        return {}
    end

    return projects
end

local function save_projects(projects)
    vim.fn.mkdir(vim.fn.stdpath("state"), "p")

    local file = io.open(project_file, "w")
    if not file then
        return
    end

    file:write(vim.json.encode(projects))
    file:close()
end

local function add_recent_project()
    local cwd = vim.fs.normalize(vim.fn.getcwd())

    if cwd == "" or vim.fn.isdirectory(cwd) == 0 then
        return
    end

    local projects = read_projects()
    local updated = { cwd }

    for _, path in ipairs(projects) do
        path = vim.fs.normalize(path)

        if path ~= cwd and vim.fn.isdirectory(path) == 1 then
            table.insert(updated, path)
        end

        if #updated >= max_projects then
            break
        end
    end

    save_projects(updated)
end

local group = vim.api.nvim_create_augroup(
    "RecentProjects",
    { clear = true }
)

vim.api.nvim_create_autocmd(
    { "VimEnter", "DirChanged" },
    {
        group = group,
        callback = add_recent_project,
    }
)

-----------------------------------------------------------
-- Recent file items
-----------------------------------------------------------
local function recent_files()
    local items = {}

    for _, file in ipairs(vim.v.oldfiles) do
        if #items >= 8 then
            break
        end

        if vim.fn.filereadable(file) == 1 then
            local path = vim.fn.fnamemodify(file, ":p")
            local filename = vim.fn.fnamemodify(path, ":t")
            local directory = vim.fn.fnamemodify(path, ":h")

            table.insert(items, {
                name = string.format(
                    "%-25s %s",
                    filename,
                    vim.fn.fnamemodify(directory, ":~")
                ),

                section = "Recent Files",

                action = function()
                    -- Change working directory to the file's directory.
                    vim.cmd.cd(vim.fn.fnameescape(directory))

                    -- Open the file.
                    vim.cmd.edit(vim.fn.fnameescape(path))

                    -- Close the starter page.
                    starter.close()
                end,
            })
        end
    end

    return items
end
-----------------------------------------------------------
-- Recent project items
-----------------------------------------------------------

local function recent_projects()
    local items = {}

    for _, path in ipairs(read_projects()) do
        if vim.fn.isdirectory(path) == 1 then
            local name = vim.fn.fnamemodify(path, ":t")
            local display_path = vim.fn.fnamemodify(path, ":~")

            table.insert(items, {
                name = string.format("%-18s %s", name, display_path),
                section = "Recent Projects",

                action = function()
                    vim.cmd.cd(vim.fn.fnameescape(path))
                    starter.close()
                end,
            })
        end
    end

    if #items == 0 then
        table.insert(items, {
            name = "No recent projects yet",
            section = "Recent Projects",
            action = "",
        })
    end

    return items
end

-----------------------------------------------------------
-- ASCII logo
-----------------------------------------------------------
-- [[███╗   ██╗██╗   ██╗██╗███╗   ███╗]],
-- [[████╗  ██║██║   ██║██║████╗ ████║]],
-- [[██╔██╗ ██║██║   ██║██║╚██╔████╔██║]],
-- [[██║╚██╗██║╚██████╔╝██║ ╚═╝██║╚═╝██║]],
-- [[██║ ╚████║ ╚═════╝ ██║     ██║     ██║]],
-- [[╚═╝  ╚═══╝         ╚═╝     ╚═╝     ╚═╝]],
-- [[]],
-- [[                  N E O V I M]],
-- [[             A modal text editor]],
--
-- [[.__   __.  _______   ______   ____    ____  __  .___  ___.]],
-- [[|  \ |  | |   ____| /  __  \  \   \  /   / |  | |   \/   |]],
-- [[|   \|  | |  |__   |  |  |  |  \   \/   /  |  | |  \  /  |]],
-- [[|  . `  | |   __|  |  |  |  |   \      /   |  | |  |\/|  |]],
-- [[|  |\   | |  |____ |  `--'  |    \    /    |  | |  |  |  |]],
-- [[|__| \__| |_______| \______/      \__/     |__| |__|  |__|]],

-- [[      ..                                                     ..            ]],
-- [[x .d88"                                                x .d88"             ]],
-- [[ 5888R                 u.    u.                         5888R              ]],
-- [[ '888R        .u     x@88k u@88c.       .        .u     '888R        uL    ]],
-- [[  888R     ud8888.  ^"8888""8888"  .udR88N    ud8888.    888R    .ue888Nc..]],
-- [[  888R   :888'8888.   8888  888R  <888'888k :888'8888.   888R   d88E`"888E`]],
-- [[  888R   d888 '88%"   8888  888R  9888 'Y"  d888 '88%"   888R   888E  888E ]],
-- [[  888R   8888.+"      8888  888R  9888      8888.+"      888R   888E  888E ]],
-- [[  888R   8888L        8888  888R  9888      8888L        888R   888E  888E ]],
-- [[ .888B . '8888c. .+  "*88*" 8888" ?8888u../ '8888c. .+  .888B . 888& .888E ]],
-- [[ ^*888%   "88888%      ""   'Y"    "8888P'   "88888%    ^*888%  *888" 888& ]],
-- [[   "%       "YP'                     "P'       "YP'       "%     `"   "888E]],
-- [[                                                                .dWi   `88E]],
-- [[                                                                4888~  J8% ]],
-- [[                                                                 ^"===*"`  ]],
local logo = {
    [[      ..                                                     ..            ]],
    [[x .d88"                                                x .d88"             ]],
    [[ 5888R                 u.    u.                         5888R              ]],
    [[ '888R        .u     x@88k u@88c.       .        .u     '888R        uL    ]],
    [[  888R     ud8888.  ^"8888""8888"  .udR88N    ud8888.    888R    .ue888Nc..]],
    [[  888R   :888'8888.   8888  888R  <888'888k :888'8888.   888R   d88E`"888E`]],
    [[  888R   d888 '88%"   8888  888R  9888 'Y"  d888 '88%"   888R   888E  888E ]],
    [[  888R   8888.+"      8888  888R  9888      8888.+"      888R   888E  888E ]],
    [[  888R   8888L        8888  888R  9888      8888L        888R   888E  888E ]],
    [[ .888B . '8888c. .+  "*88*" 8888" ?8888u../ '8888c. .+  .888B . 888& .888E ]],
    [[ ^*888%   "88888%      ""   'Y"    "8888P'   "88888%    ^*888%  *888" 888& ]],
    [[   "%       "YP'                     "P'       "YP'       "%     `"   "888E]],
    [[                                                                .dWi   `88E]],
    [[                                                                4888~  J8% ]],
    [[                                                                 ^"===*"`  ]],
}

-----------------------------------------------------------
-- Setup
-----------------------------------------------------------

starter.setup({
    autoopen = true,
    evaluate_single = false,

    header = table.concat(logo, "\n"),


    footer = function()
        local weekdays = {
            "Sunday", "Monday", "Tuesday", "Wednesday",
            "Thursday", "Friday", "Saturday",
        }

        local months = {
            "January", "February", "March", "April",
            "May", "June", "July", "August",
            "September", "October", "November", "December",
        }
        local t = os.date("*t")
        local v = vim.version()

        local date = string.format(
            "%s, %s %02d, %04d",
            weekdays[t.wday],
            months[t.month],
            t.day,
            t.year
        )

        local time = os.date("%H:%M:%S")

        return table.concat({
            "",
            date,
            time,
            "",
            string.format(
                "Neovim %d.%d.%d | lencelg from Arcadia Bay",
                v.major,
                v.minor,
                v.patch
            ),
        }, "\n")
    end,

    items = {
        recent_files,
        recent_projects,
    },

    content_hooks = {
        starter.gen_hook.adding_bullet(""),
        starter.gen_hook.indexing("all", {
            "Recent Files",
            "Recent Projects",
        }),
        starter.gen_hook.aligning("center", "center"),
        starter.gen_hook.padding(3, 2),
    },
})

-----------------------------------------------------------
-- Highlights
-----------------------------------------------------------

local highlights = {
    MiniStarterHeader = {
        fg = "#7aa2f7",
        bold = true,
    },

    MiniStarterSection = {
        fg = "#bb9af7",
        bold = true,
    },

    MiniStarterItem = {
        fg = "#c0caf5",
    },

    MiniStarterCurrent = {
        fg = "#1a1b26",
        bg = "#7aa2f7",
        bold = true,
    },

    MiniStarterFooter = {
        fg = "#565f89",
        italic = true,
    },

    MiniStarterItemPrefix = {
        fg = "#e0af68",
        bold = true,
    },
}

for group_name, options in pairs(highlights) do
    vim.api.nvim_set_hl(0, group_name, options)
end
