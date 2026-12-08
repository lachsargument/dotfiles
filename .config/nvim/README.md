# Neovim 配置使用说明

## 目录结构

```
~/.config/nvim/
├── init.lua                    # 入口：加载模块 → 应用配色 → 启动 lazy.nvim
├── lazy-lock.json              # 插件版本锁定文件（由 lazy 自动维护）
├── colors/
│   └── horoyoi.lua             # 配色方案（256 色 cterm）
├── lua/
│   ├── config/
│   │   ├── options.lua         # 编辑器选项
│   │   ├── keymaps.lua         # 全局快捷键
│   │   └── autocmds.lua        # 自动命令
│   └── plugins/                # lazy.nvim 自动扫描这个目录
│       ├── treesitter.lua
│       ├── neo-tree.lua
│       └── bufferline.lua
└── after/ftplugin/
    └── neo-tree.lua            # neo-tree 缓冲区的局部设置
```

加载顺序（见 `init.lua`）：`options` → `keymaps` → `autocmds` → `colorscheme horoyoi` → `lazy.setup`。

配色必须在 `lazy.setup()` **之前**应用：bufferline 在 setup 时注册自己的高亮组，配色若后设会执行 `highlight clear` 把它们清掉。

---

## Leader 键

配置中没有设置 `mapleader`，所以 leader 是 Vim 默认的**反斜杠 `\`**。

下文写作 `<leader>` 的地方，实际按的是 `\`。

---

## 快捷键

### 自定义快捷键（全局，普通模式）

| 按键 | 作用 |
|---|---|
| `\e` | 打开/关闭左侧文件树（Neotree toggle） |
| `\x` | 关闭当前 buffer 但保留窗口布局（Bdelete）。在文件树里按无效果 |
| `Tab` | 切到下一个 buffer |
| `Shift-Tab` | 切到上一个 buffer |
| `F10` | 打印光标处的高亮组信息（调试配色用） |

`F10` 输出形如：

```
Tree-sitter: @keyword, @keyword.function | Syntax: | Link:
```

分别是 tree-sitter 的 capture 名、传统 syntax 组名、以及它最终链接到的组名。想改某处颜色时，先用它查出组名，再去 `colors/horoyoi.lua` 里加一行。

### 文件树（neo-tree）内的按键

光标在文件树窗口时生效，这些是 neo-tree 的默认映射，配置里没有改动。

**导航**

| 按键 | 作用 |
|---|---|
| `<CR>` / 双击 | 打开文件 / 展开目录 |
| `<Space>` | 展开/折叠当前节点 |
| `C` | 折叠当前节点 |
| `z` | 折叠所有节点 |
| `<BS>` | 上一级目录作为根 |
| `.` | 把光标所在目录设为根 |
| `R` | 刷新 |
| `q` | 关闭文件树窗口 |
| `?` | 显示所有按键帮助 |

**打开方式**

| 按键 | 作用 |
|---|---|
| `s` | 在垂直分屏中打开 |
| `S` | 在水平分屏中打开 |
| `t` | 在新标签页中打开 |
| `P` | 浮窗预览（`l` 聚焦预览，`<C-f>`/`<C-b>` 滚动，`<Esc>` 关闭） |

**文件操作**

| 按键 | 作用 |
|---|---|
| `a` | 新建文件（结尾加 `/` 则建目录） |
| `A` | 新建目录 |
| `r` | 重命名 |
| `b` | 只重命名主文件名（不含扩展名） |
| `d` | 删除 |
| `y` / `x` / `p` | 复制 / 剪切 / 粘贴 |
| `c` / `m` | 复制到 / 移动到（输入目标路径） |
| `i` | 显示文件详情 |

**筛选与排序**

| 按键 | 作用 |
|---|---|
| `/` | 模糊查找 |
| `f` | 输入过滤词并提交 |
| `<C-x>` | 清除过滤 |
| `H` | 切换隐藏文件显示 |
| `o` 系列 | 排序：`on` 名称、`os` 大小、`ot` 类型、`om` 修改时间、`oc` 创建时间、`og` git 状态 |
| `[g` / `]g` | 跳到上一个/下一个 git 修改的文件 |
| `<` / `>` | 切换数据源（filesystem / buffers / git_status） |

**注意**：配置里 `hide_dotfiles` 和 `hide_gitignored` 都是 `false`，所以点文件和被 gitignore 的文件默认都显示。

---

## 编辑器选项

见 `lua/config/options.lua`。

| 选项 | 值 | 说明 |
|---|---|---|
| `tabstop` / `shiftwidth` / `softtabstop` | 4 | 缩进宽度 4 |
| `expandtab` | true | Tab 转空格 |
| `number` | true | 显示行号 |
| `relativenumber` | true | 其余行显示相对行号，当前行仍显示绝对行号 |
| `background` | dark | 深色背景 |
| `termguicolors` | **false** | 走 256 色 cterm 路线，不用真彩色 |
| `clipboard` | unnamedplus | 与系统剪贴板打通，`y`/`p` 直接跨程序 |
| `maxmempattern` | 2000 | 正则匹配内存上限，避免大文件报错 |

`statusline` 在默认值后追加了 ` %{winwidth(0)}`，即状态栏最右边那个数字是**当前窗口宽度**。不想要的话删掉 `options.lua` 里那一行即可。

---

## 自动命令

见 `lua/config/autocmds.lua`。

**插入模式的括号光标**：在插入模式下，当光标紧邻 `()[]{}<>` 中任一括号时，光标变成块状；离开括号或退出插入模式则恢复。目的是让 `MatchParen` 的配对高亮更容易看清。

见 `lua/plugins/treesitter.lua`。

**tree-sitter 自动启动**：每次 `FileType` 触发时尝试为该 buffer 启动 tree-sitter 高亮，用 `pcall` 包住，没装对应 parser 时静默跳过。

---

## 配色 horoyoi

`colors/horoyoi.lua` 是一个标准 colorscheme 文件，可以用 `:colorscheme horoyoi` 切换，`:colorscheme <Tab>` 补全里也能看到。

特点：

- 纯 `ctermfg` / `ctermbg` 定义（256 色），因为 `termguicolors = false`
- `Normal` / `StatusLine` / `SignColumn` 等设了 `ctermbg = "none"`，**背景透明**，透出终端本身的背景色
- 同时定义了传统 syntax 组（`Comment`、`String`、`Function`…）和 tree-sitter capture（`@keyword`、`@variable`、`@function.call`…）

窗口分割线由 `WinSeparator` 控制（`ctermfg = 244` 中灰）。`NeoTreeWinSeparator` 是 link 到它的，所以文件树那条线跟着一起变。分割线用的字符由 `fillchars` 决定，默认是 `│`；想换成更细或更粗可在 `options.lua` 里设 `vim.opt.fillchars:append({ vert = "▏" })`（细）或 `"┃"`（粗）。

改配色的流程：光标停在想改的位置 → 按 `F10` 看组名 → 在 `horoyoi.lua` 里增删对应的 `nvim_set_hl` 行 → `:source` 该文件或重启。

**注意**：这个方案只写了 cterm 属性。如果哪天把 `termguicolors` 打开，所有颜色都会失效，需要补 `fg` / `bg` 十六进制值。

---

## 插件

当前四个插件，由 [lazy.nvim](https://github.com/folke/lazy.nvim) 管理。

| 插件 | 作用 |
|---|---|
| `nvim-treesitter` | 语法解析与高亮 |
| `neo-tree.nvim` | 文件树（含依赖 plenary.nvim、nui.nvim） |
| `bufferline.nvim` | 顶部 buffer 标签栏 |
| `bufdelete.nvim` | 提供 `:Bdelete`，关 buffer 不破坏窗口布局 |

### 管理命令

| 命令 | 作用 |
|---|---|
| `:Lazy` | 打开管理界面（界面内 `I` 装、`U` 更新、`X` 卸载、`?` 帮助） |
| `:Lazy sync` | 安装缺失 + 更新 + 清理，一步到位 |
| `:Lazy update` | 更新所有插件并写入 `lazy-lock.json` |
| `:Lazy restore` | 按 `lazy-lock.json` 回滚到锁定版本 |
| `:Lazy profile` | 查看各插件启动耗时 |

`lazy-lock.json` 建议纳入版本管理，换机器时 `:Lazy restore` 就能复现完全一致的插件版本。

### tree-sitter parser

| 命令 | 作用 |
|---|---|
| `:TSInstall <语言>` | 安装 parser，如 `:TSInstall lua python c` |
| `:TSUpdate` | 更新已安装的 parser |
| `:TSUninstall <语言>` | 卸载 |
| `:TSLog` | 查看安装日志（编译失败时看这个） |

`lua/plugins/treesitter.lua` 里有一段被注释掉的 `ts.install({...})`，取消注释即可在启动时自动装齐常用语言。没装 parser 的文件类型会退回 Vim 传统 syntax 高亮，不会报错。

### bufferline 行为

- `always_show_bufferline = false`：只有一个 buffer 时不显示标签栏
- 不显示图标和关闭按钮（无 nerd font 依赖），修改过的 buffer 标记为 `[+]`
- 当前 buffer 是一整块浅蓝底（153）+ 深蓝加粗文字（17）；其余 buffer 灰色 146、透明底
- 想反过来（深蓝底浅色字）把 `buffer_selected` 里的 `ctermfg` / `ctermbg` 对调即可，`modified_selected`、`duplicate_selected`、`separator_selected`、`indicator_selected` 四组要一起改
- 名称超过 24 字符从左侧截断，重名文件自动加路径前缀区分
- 文件树窗口不计入标签，并在其上方显示 "File Explorer" 标题（白色加粗，用 `HoroyoiTitle` 组）

除选中项外，标签栏背景均为 `ctermbg = "none"`（透明）。配色跟随 `colors/horoyoi.lua`：255 白、146 灰、153 蓝、244 分隔线、194 已修改标记、17 深蓝。改配色时两处要一起改。

### neo-tree 配色

保持 neo-tree 默认的"蓝 / 白"分工，只把蓝换成 153。文件树里的蓝色只有一个源头：

```
NeoTreeDirectoryName ─┐
NeoTreeDirectoryIcon ─┴→ Directory        （内置组，默认 ANSI 12 浅蓝）
NeoTreeFileIcon ──────→ NeoTreeDirectoryIcon
```

其余组要么定义为 `NONE`（继承 `Normal`，白色），要么只给了 `guifg` 十六进制值——在 `termguicolors = false` 下 gui 值不参与渲染，同样退回白色。所以 `colors/horoyoi.lua` 里只需重设 `Directory` 一行，目录名、目录图标、文件图标一起变色，文件名等保持白色。

两个坑：

1. **`Directory` 必须同时给 `fg` 和 `ctermfg`。** neo-tree 决定要不要链接时，探测的是目标组的 **gui** 颜色；只写 `ctermfg` 会被判定为"没颜色"而放弃链接，目录名反而变白。gui 值在此纯粹是喂给这段判断逻辑的。
2. **不要直接覆盖 `NeoTree*` 组。** 它们用 `highlight default` 注册，而配色在 neo-tree 之前加载，所以你写的定义会永久生效、绕过 neo-tree 自己的 fallback 链，牵一发动全身。改源头组更安全。

同理，bufferline 的 offset 标题曾经写 `highlight = "Directory"`，于是 "File Explorer" 跟着变蓝；现在指向独立的 `HoroyoiTitle`（白色加粗），与目录颜色解耦。

### neo-tree 行为

- `lazy = false`：必须启动即加载，否则 `nvim .` 时它来不及接管 netrw，会退回 Vim 自带的目录浏览器
- 图标用纯 ASCII（`[+]` `[-]` `[ ]`），git 状态用单字母（`A` 新增、`M` 修改、`D` 删除、`R` 重命名、`U` 未跟踪、`C` 冲突等）
- `close_if_last_window`：关掉最后一个文件后，树不会独自留在屏幕上挡着 `:q`
- `follow_current_file`：切换 buffer 时树自动展开并定位到该文件（`leave_dirs_open = false`，离开后自动收起展开过的目录）
- `use_libuv_file_watcher`：用 OS 文件监听，`git checkout` 或外部编辑器改动会自动反映，不用手动按 `R`
- `sort_case_insensitive`：排序忽略大小写，`README.md` 不再被甩到小写文件后面
- 状态栏被 `after/ftplugin/neo-tree.lua` 换成了固定文字，去掉了默认的行列号和只读标记

---

## 如何扩展

### 加一个插件

在 `lua/plugins/` 下新建一个文件，返回一个 spec 表即可，主配置完全不用动：

```lua
-- lua/plugins/gitsigns.lua
return {
    "lewis6991/gitsigns.nvim",
    opts = {
        signs = {
            add = { text = "+" },
            change = { text = "~" },
        },
    },
}
```

保存后重启 Neovim，lazy 会提示安装；或直接 `:Lazy sync`。

`opts = {}` 是简写，lazy 会自动调用 `require("插件名").setup(opts)`。只有需要写逻辑（如注册快捷键、条件判断）时才用 `config = function() ... end`。

### 加快捷键

- 全局的写进 `lua/config/keymaps.lua`
- 只属于某个插件的，写进该插件 spec 的 `keys` 字段（这会让插件变成按键触发才加载，注意别用在 neo-tree 这类需要启动就生效的插件上）
- 只对某种文件类型生效的，新建 `after/ftplugin/<filetype>.lua`，在里面用 `vim.keymap.set(..., { buffer = 0 })`

### 加文件类型局部设置

`after/ftplugin/python.lua` 这样的文件会在打开对应类型文件时自动执行：

```lua
vim.opt_local.colorcolumn = "100"
vim.opt_local.textwidth = 100
```

用 `vim.opt_local` 而非 `vim.opt`，避免污染其他 buffer。

---

## 排错

| 现象 | 排查方向 |
|---|---|
| 启动报错 | `:messages` 看完整错误；`:Lazy` 看是否有插件加载失败 |
| 颜色不对 | `F10` 查高亮组；确认 `termguicolors` 仍为 `false`；终端是否支持 256 色（`echo $TERM` 应含 `256color`） |
| `nvim .` 打开的是 netrw | 确认 `lua/plugins/neo-tree.lua` 里有 `lazy = false` |
| 高亮失效/变白 | 某个语言缺 parser，`:TSInstall <语言>`；或 `:checkhealth nvim-treesitter` |
| 剪贴板不通 | `:checkhealth provider`，macOS 一般自带 `pbcopy` 不用额外配置 |
| 整体自检 | `:checkhealth` |
