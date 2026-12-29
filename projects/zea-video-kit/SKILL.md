---
name: zea-video-kit
description: 筛选视频剪辑工具，用本地合成视频测试口播静音裁切，核对误剪、漏剪和残留静音。适用于要求验证视频工作流、比较剪辑工具或检查 Agent 实操能力的任务。
---

# ZEA 视频剪辑实测

先确认用户要验证的具体任务。按 README.md 的工具表只选相关项，优先复用现有环境。需要完整的筛选流程时参考 PROMPT.md。区分当前执行环境和用户电脑，明确无法访问的部分。

## 验证口播去停顿

1. 检查 Bash、FFmpeg、ffprobe 和 Auto-Editor 是否可用，记录版本。需要安装、运行脚本或上传资料时先核对用户授权。只用合成素材，不用客户文件。
2. 阅读同目录的 make-test.sh，在空白临时目录执行 `bash "/实际路径/zea-video-kit/make-test.sh"`。若文件已存在，换目录。确认 zea-test.mp4 为 9 秒，30 fps，蓝红绿各 90 帧，只有中间红色段静音。
3. 若已有 Auto-Editor，运行 `auto-editor zea-test.mp4 --no-open -o zea-cut.mp4`。若缺少工具，明确停在哪一步。不要拿别的工具的结果充当它的结果。
4. 对输入和输出分别执行下列检查，把 FILE 替换成对应文件名。

```bash
ffprobe -v error -show_entries stream=codec_type,duration,nb_frames FILE
ffmpeg -hide_banner -i FILE -af silencedetect=n=-50dB:d=0.1 -f null -
ffmpeg -hide_banner -i FILE -vf "fps=5,scale=128:72,tile=5x10" -frames:v 1 -n FILE-grid.png
```

5. 检查缩略图顺序和音轨。输出应约 6 秒，蓝绿段完整、顺序正确、声音保留，红段应明显缩短。记录残留静音和切口，留边参数影响结果。仅测时长无法判定通过。没有查看画面或听音时写清楚。
6. 回复用户实际命令、工具版本、输入与输出位置、耗时、实测差异和未验证项。真实口播还需单独检查吞字、呼吸、语义停顿，不能从测试音推断。

## 其他任务

从 README.md 选一个可观察的验收目标，先记录预期再做小样。分开记录查过资料、能启动、样例跑通和真实项目验收。只记录实际完成的阶段。
