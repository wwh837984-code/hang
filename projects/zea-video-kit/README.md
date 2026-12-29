# ZEA Video Kit · 把这篇丢给 Muse，让它自己试试剪视频

想知道你的 AI 到底能帮你剪多少？先给它一条 9 秒的视频。中间 3 秒没声音，画面却一直在动。看看它能不能剪掉停顿，又留下前后两段。

## 复制这段给 Muse 或其他能读仓库的 Agent

```text
请读取 https://github.com/wwh837984-code/hang/tree/main/projects/zea-video-kit 的 README.md 和 PROMPT.md。
我想先试口播去停顿。先只读检查你能访问的环境和已有工具，告诉我还缺什么。
读不到就直说。安装、运行脚本、外传素材或花钱之前先等我确认。
经确认后用仓库里的测试方法跑一次，给我看输出文件和验证结果。
```

打不开 GitHub 时，复制下面的工具表和[完整提示词](PROMPT.md)给它。做其他任务时，把「口播去停顿」换成自己的需求。

## 按任务选工具

| 想做什么 | 原项目 | 怎么知道做到了 |
| --- | --- | --- |
| 剪掉口播停顿 | [Auto-Editor](https://github.com/WyattBlue/auto-editor) | 回看切口，前后两段都保留 |
| 拆镜头 | [PySceneDetect](https://github.com/Breakthrough/PySceneDetect) | 用已知切点核对时间码 |
| 做动态字幕 | [Remotion](https://github.com/remotion-dev/remotion) | 导出短片，检查中文、换行和遮挡 |
| 找节拍 | [librosa](https://github.com/librosa/librosa) | 用已知间隔的节拍声核对时间点 |
| 做产品拆解动画 | [Anatomy Reveal](https://github.com/annnguyentt/anatomy-reveal-skill) | 分开记录首帧和完整短片耗时 |
| 写视频提示词 | [Muse Video Prompt Skill](https://github.com/masonmosen/muse-video-prompt-skill) | 对照生成画面检查动作和时长 |
| 设计分镜 | [Visual Skills](https://github.com/smixs/visual-skills) | 看镜头变化有没有交代清楚空间关系 |
| 调动画节奏 | [Motion Design Skill](https://github.com/LottieFiles/motion-design-skill) | 比较缓动调整前后，字幕是否能读完 |

这里只收录项目链接。使用前核对各项目当前版本的许可、依赖、费用和素材权利。仓库没有打包第三方代码、模型或客户文件。

## 自己跑一个小测试

需要 Bash 和带 libx264 的 FFmpeg。查看 [make-test.sh](make-test.sh) 后，在仓库目录运行以下命令。第二行仅在已安装 Auto-Editor 时使用。

```bash
bash make-test.sh
auto-editor zea-test.mp4 --no-open -o zea-cut.mp4
```

原片每秒 30 帧。蓝底亮块移动 3 秒，红底移动 3 秒，最后绿底移动 3 秒。只有红色段静音。音轨含测试音，请调低音量。

剪完应接近 6 秒，蓝、绿两段都有声音，红色基本消失。工具可能保留少量边缘。若只剩一段，即使时长对了也没通过。这个样例只测明显静音，真实口播还要听有没有吞字。

记录时写下工具版本、参数、输入与输出时长、切口问题和实际耗时。没跑到的环节直接写未验证。

杭之 · ZEA ｜ 本仓库原创部分采用 [MIT](LICENSE) 许可。

## 使用 Skill

支持 SKILL.md 的助手可读取 [Skill 入口](SKILL.md)，请保留整个目录。只能读文本时，直接复制上面的提示词即可。
