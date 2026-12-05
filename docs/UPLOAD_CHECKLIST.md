# Archive 上传与提审清单

工程侧已完成：Team `4S5CA36KVR`、仅 iPhone、显示名「神啊救救我吧」、部署目标 iOS 17、图标去透明、隐私清单、商店文案草稿。

按顺序勾选即可。

## A. 账号与协议（浏览器）

- [ ] 使用已加入 Apple Developer Program 的 Apple ID 登录 [developer.apple.com/account](https://developer.apple.com/account)
- [ ] 确认 Membership 有效，Team ID 为 `4S5CA36KVR`
- [ ] 打开 [App Store Connect](https://appstoreconnect.apple.com) → **协议、税务和银行业务**，完成提示中的协议（免费 App 也常需处理）

## B. 标识符（可选，首次上传也可自动创建）

- [ ] [Identifiers](https://developer.apple.com/account/resources/identifiers/list) 中确认或新建 App ID：`com.neo.GodHelpMe`

## C. Xcode 签名与 Archive

1. 打开 `GodHelpMe.xcodeproj`
2. **Xcode → Settings → Accounts**：登录上述 Apple ID，确认能看到 Team `4S5CA36KVR`
3. 选中 Target **GodHelpMe** → **Signing & Capabilities**
   - Signing：Automatic
   - Team：选 `4S5CA36KVR` 对应团队
4. 顶部设备选 **Any iOS Device (arm64)**（不要选模拟器）
5. 菜单 **Product → Archive**，等待 Organizer 出现归档
6. **Distribute App → App Store Connect → Upload**
   - 保持默认选项（自动签名）
   - 上传成功后记下构建号（当前为 `1.0 (1)`）

常见问题：

| 现象 | 处理 |
|------|------|
| 无 Archive 菜单 / 灰色 | 设备改成 Any iOS Device，不要选 Simulator |
| Signing 失败 | Accounts 里重新登录；确认付费会员未过期 |
| Bundle ID 不可用 | 换 ID 或在该 Team 下删除冲突标识符 |
| 图标含 alpha | 工程已处理；若仍报错，在 Assets 里重新导出无透明 PNG |

## D. Connect 创建 App 与填写资料

1. App Store Connect → **我的 App** → **+** → 新建 App
2. 平台：iOS；名称：`神啊救救我吧`；语言：简体中文；Bundle ID：`com.neo.GodHelpMe`；SKU：`godhelpme-ios-001`
3. 按 [`APP_STORE_METADATA.md`](./APP_STORE_METADATA.md) 填写描述、关键词、类别、版权
4. 上传截图（6.7"/6.9" 与 6.1" 各至少 1 张）
5. 填入已托管的隐私政策 URL、技术支持 URL（见 [`HOSTING.md`](./HOSTING.md)）
6. App 隐私：声明不收集数据
7. 完成年龄分级问卷
8. **构建版本**：选择刚上传的 `1.0 (1)`（上传后可能需等 5–15 分钟才出现）

## E. 提交审核

- [ ] 版本页信息全部无黄色缺失提示
- [ ] 导出合规：本应用仅用标准加密（HTTPS 系统库级别 / 无自定义加密）——一般选「否」使用豁免，或按问卷「仅使用 Apple 操作系统加密」类选项
- [ ] 内容版权：确认木鱼图、音效为你拥有或有权使用
- [ ] 点击 **添加以供审核** → **提交以供审核**

## F. 审核期间

- 状态变为「等待审核」→「审核中」通常数小时到几天
- 若被拒：在 Resolution Center 查看原因；把拒信内容发我，我帮你改工程或回复说明

## 本机快速自检命令

```bash
cd /Users/renmeng/code/ios/GodHelpMe
xcodebuild -scheme GodHelpMe -destination 'generic/platform=iOS' -configuration Release build
```

能成功 `build` 后再 Archive 更稳妥。
