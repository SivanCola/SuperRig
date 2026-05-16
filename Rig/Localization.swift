import Foundation

enum AppLanguage: String, Codable, CaseIterable, Equatable, Sendable {
    case en
    case zhHans = "zh-Hans"

    var displayName: String {
        switch self {
        case .en: "English"
        case .zhHans: "中文"
        }
    }
}

enum Localization: Sendable {
    private static let lock = NSLock()
    nonisolated(unsafe) private static var _language: AppLanguage = .en

    static var language: AppLanguage {
        lock.lock()
        defer { lock.unlock() }
        return _language
    }

    static func setLanguage(_ language: AppLanguage) {
        lock.lock()
        defer { lock.unlock() }
        _language = language
    }

    static let zh: [String: String] = [
        "General": "通用",
        "Agents": "代理",
        "Prompts": "提示词",
        "Projects": "项目",
        "Language": "语言",
        "Default click action": "默认点击操作",
        "Launch terminal into project": "启动终端到项目",
        "Open prompt box": "打开提示框",
        "The other action runs on right-click or two-finger tap, so both are always reachable.": "另一操作通过右键或双指轻触触发，因此两者始终可用。",
        "Instant Space switching": "即时空间切换",
        "When focusing a session on a different Space, switch instantly instead of the default macOS slide animation. Requires Input Monitoring permission.": "聚焦其他空间的会话时，使用即时切换而非 macOS 默认的滑动动画。需要输入监听权限。",
        "Open Input Monitoring Settings": "打开输入监听设置",
        "Worktrees": "工作树",
        "Always use worktrees": "始终使用工作树",
        "When enabled, the worktree badge is on by default in the prompt box.": "启用后，提示框中的工作树标记默认开启。",
        "Worktree location": "工作树位置",
        "Temp directory": "临时目录",
        "Parent of project": "项目父目录",
        "Where new worktrees are created. Temp is cleaned on reboot; parent directory keeps them alongside the project.": "新工作树的创建位置。临时目录在重启时清理；父目录将其保留在项目旁边。",
        "Startup command": "启动命令",
        "Each agent runs its startup command in a new Ghostty session. Disabled agents are hidden from the launcher row.": "每个代理在新的 Ghostty 会话中运行其启动命令。禁用的代理不会显示在启动器行中。",
        "New": "新建",
        "No saved prompts yet.": "暂无已保存的提示词。",
        "Tap + to create one.": "点击 + 创建一个。",
        "Prompt body": "提示词内容",
        "Delete": "删除",
        "Add project…": "添加项目…",
        "No projects yet. Add one to set its folder as the working directory for new sessions.": "暂无项目。添加一个项目以将其文件夹设为新会话的工作目录。",
        "Projects set the working directory for new sessions. Selecting a project in the launcher filters the session list to that project.": "项目为新会话设置工作目录。在启动器中选择项目会将会话列表筛选为该项目。",
        "Project name": "项目名称",
        "Remove project": "移除项目",
        "Rig hit a snag": "Rig 遇到了问题",
        "OK": "好的",
        "Settings": "设置",
        "Settings…": "设置…",
        "Cascade": "层叠",
        "Grid": "网格",
        "Side by Side": "并排",
        "Fill Screen": "全屏",
        "Arrange windows": "排列窗口",
        "Remove": "移除",
        "Remove All": "移除全部",
        "No project": "无项目",
        "Backgrounded — click to bring forward": "已置后 — 点击前置",
        "Open beside Ghostty": "在 Ghostty 旁边打开",
        "All projects": "所有项目",
        "Show all": "显示全部",
        "Run": "运行",
        "No saved prompts — add some in Settings": "暂无已保存的提示词 — 请在设置中添加",
        "Saved prompts": "已保存的提示词",
        "Close": "关闭",
        "Prompt": "提示",
        "Create a worktree": "创建工作树",
        "Disable worktree": "禁用工作树",
        "Recent": "最近",
        "Created": "创建时间",
        "Custom": "自定义",
        "owner/name or URL": "owner/name 或 URL",
        "Add": "添加",
        "Cancel": "取消",
        "Refresh": "刷新",
        "Loading…": "加载中…",
        "pull requests": "拉取请求",
        "items": "项目",
        "YOLO mode": "YOLO 模式",
        "Permission mode": "权限模式",
        "Default": "默认",
        "Accept edits": "接受编辑",
        "Plan only": "仅计划",
        "Auto": "自动",
        "Don't ask": "不再询问",
        "Bypass permissions": "绕过权限",
        "Choose": "选择",
        "Select a project folder": "选择一个项目文件夹",
        "Display": "显示器",
        "Follow active screen": "跟随活跃屏幕",
        "Fixed screen": "固定屏幕",
        "Screen": "屏幕",
        "Main display": "主显示器",
        "Choose which screen the Rig panel anchors to.": "选择 Rig 面板锚定到哪个屏幕。",
        "Rig Settings": "Rig 设置",
        "Display %@": "显示器 %@",
        "Detected: %@": "已检测：%@",
        "Add %@…": "添加 %@…",
        "scope": "范围",
        "repo": "仓库",
        "Select a %@": "选择一个%@",
        "Pick a %@ to see items.": "选择一个%@以查看项目。",
        "No open %@.": "没有打开的%@。",
        "Open %@": "打开 %@",
        "Open in native Split View": "在原生分屏中打开",
        "Issues": "议题",
        "PRs": "PR",
        "Repo": "仓库",
        "Use owner/name or a github.com URL.": "请使用 owner/name 或 github.com URL。",
        "gh: command not found": "找不到 gh 命令",
        "Repo not found": "找不到仓库",
        "Select a repo": "选择一个仓库",
        "Unknown flavor: %@": "未知类型：%@",
        "gh exited %@": "gh 退出码：%@",
        "No project selected": "未选择项目",
        "Project is not a git repository": "项目不是 git 仓库",
        "Worktree name is empty": "工作树名称为空",
        "git not found": "找不到 git 命令",
        "git worktree add failed": "git worktree add 失败",
        "AppleScript could not be compiled.": "AppleScript 无法编译。",
        "Ghostty returned an unreadable AppleScript result.": "Ghostty 返回了无法读取的 AppleScript 结果。",
        "Ghostty is not installed in /Applications.": "Ghostty 未安装在 /Applications 中。",
        "Rig could not find that Ghostty window for split view.": "Rig 找不到用于分屏的 Ghostty 窗口。",
        "Rig opened the URL, but could not find the browser window to arrange.": "Rig 已打开 URL，但找不到可排列的浏览器窗口。",
        "Rig needs Accessibility permission to arrange windows. Open System Settings > Privacy & Security > Accessibility, enable Rig, then try again.": "Rig 需要辅助功能权限来排列窗口。请打开系统设置 > 隐私与安全性 > 辅助功能，启用 Rig 后重试。",
    ]
}

func loc(_ key: String) -> String {
    Localization.language == .zhHans
        ? Localization.zh[key] ?? key
        : key
}
