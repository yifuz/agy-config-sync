# Antigravity 配置与主题同步仓库（agy-config-sync）

用于跨设备同步个人 Antigravity 桌面端配置：

- `agy-powertools/settings.json`：Agy Powertools 插件设置（不含任何账号密码、密钥或本机绝对路径）
- `plugins/night-city-2077-theme/`：自制 **Night City 2077** 主题插件（含主题 JSON、壁纸与 SVG 资源）
- `apply.ps1` / `apply.sh`：新电脑一键导入脚本（自动备份目标机原有 `settings.json`）
- `sync-from-local.ps1`：把本机最新配置和主题回传到本仓库的便捷脚本

## 在新电脑上使用

先确保新电脑已安装 Antigravity Desktop 与 `agy-powertools` 插件，然后：

### Windows（PowerShell）

```powershell
git clone https://github.com/yifuz/agy-config-sync.git
cd agy-config-sync
.\apply.ps1
```

### macOS / Linux

```bash
git clone https://github.com/yifuz/agy-config-sync.git
cd agy-config-sync
bash ./apply.sh
```

执行完成后，**重启 Antigravity 桌面端**，在插件页启用 `night-city-2077-theme`，并在外观设置中选中 **Night City 2077** 主题即可。

## 日常更新同步（在主力电脑上）

改完 Powertools 设置或主题后，在本仓库目录运行：

```powershell
.\sync-from-local.ps1
git add -A && git commit -m "chore: sync agy-powertools settings and theme" && git push
```
