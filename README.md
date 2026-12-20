# Juriona App

Juriona 的 Flutter 客户端，面向 Android、iOS、Windows 和 macOS。

## 当前 UI 结构

移动端 Android/iOS 使用一致的五项底部导航：

- 首页：近期日程、待办、案件概览和快捷添加。
- 案件：案件管理、客户管理、日程待办、财务管理。
- AI：AI 会话、AI 配置、记忆、MCP、Skills。
- 法规：法规导航、法律资讯、文书模板和法律工具箱。
- 我的：邮箱、常用导航、工具箱、个人资料和设置。

Windows/macOS 使用一致的左侧导航栏和宽屏内容区域。

## 设计系统

组件风格参考 [`prism_ui`](https://github.com/chen08209/prism_ui) 的 iOS 风格、卡片、列表行、导航和弹层设计。为保证 GitHub Actions 在干净环境构建，兼容 Flutter 3.50.3 的 Prism UI 副本放在 `third_party/prism_ui` 中。

- 主色：`#1E293B`
- 辅助色：`#F8FAFC`
- 强调色：`#C8A45D`

## 连接后端

首次启动会要求输入：

1. Juriona 后端地址，例如 `https://juriona.example.com` 或 `http://localhost:9852`；
2. 邮箱；
3. 密码。

登录成功后，后端地址和 token 使用 `flutter_secure_storage` 保存。退出登录会清除本地凭据。

## 本地运行

需要 Flutter 3.50.3：

```bash
flutter pub get
flutter run
```

仓库已经包含 `android/`、`ios/`、`windows/` 和 `macos/` 平台工程目录，不需要先执行 `flutter create`。

## GitHub Actions

`.github/workflows/build.yml` 会构建四个平台，推送 `v*` 标签时将安装包发布到 [GitHub Releases](https://github.com/geekou/jurionaapp/releases)：

- Android：`juriona-android.apk`
- Windows：`juriona-windows-x64-setup.exe`，安装后通过开始菜单启动
- macOS：`juriona-macos.pkg`，安装到「应用程序」；当前未做 Developer ID 签名与公证
- iOS：配置 Ad Hoc 签名后发布 `juriona-ios.ipa`，仅支持描述文件中登记的设备；未配置时只验证编译

启用 iOS 安装包时，在仓库的 **Settings → Secrets and variables → Actions** 配置：

| Secret | 内容 |
| --- | --- |
| `IOS_CERTIFICATE_BASE64` | 带私钥的 Apple Distribution `.p12`，使用 Base64 编码 |
| `IOS_CERTIFICATE_PASSWORD` | `.p12` 导出密码 |
| `IOS_PROVISIONING_PROFILE_BASE64` | 与证书匹配的 Ad Hoc `.mobileprovision`，使用 Base64 编码，包含已登记设备和明确的 Bundle ID |

面向普通 iPhone 用户的分发需要通过 TestFlight 或 App Store。
