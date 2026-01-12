# 学习助手 App - 产品规划文档

> 为孩子打造的个性化学习成长伙伴

## 一、产品定位

### 1.1 核心理念

```
不是"学习工具"，而是"成长伙伴"

传统学习App ❌          我们的目标 ✅
─────────────          ─────────────
刷题机器                探索乐园
被动接受                主动好奇
越用越累                适时放下
外在奖励驱动            内在兴趣驱动
```

### 1.2 目标用户

- **主要用户**：小学生（你的儿子）
- **辅助用户**：家长（你）
- **使用设备**：iPad（主）、iPhone（辅）

### 1.3 核心价值

1. **让学习自然发生** - 不是逼迫，而是引导
2. **让阅读有吸引力** - 不是任务，而是探险
3. **防沉迷设计** - 学习也要适度，保护眼睛
4. **家长轻松参与** - 简单导入，清晰了解进度

---

## 二、功能模块

### 2.1 模块总览

```
┌─────────────────────────────────────────────────────────────┐
│                        学习助手 App                          │
├─────────────────────────────────────────────────────────────┤
│                                                             │
│   📚 学科学习          🎯 任务中心          📥 资料导入      │
│   ├── 语文            ├── 今日任务          ├── 截图识别    │
│   │   ├── 阅读        ├── 任务日历          ├── 拍照识别    │
│   │   ├── 写字        └── 完成记录          └── 相册导入    │
│   │   └── 测验                                              │
│   ├── 数学                                                  │
│   │   ├── 学习        🌱 成长花园          🛡️ 守护系统      │
│   │   ├── 练习        ├── 知识树            ├── 时间管理    │
│   │   └── 测验        ├── 成就徽章          ├── 护眼提醒    │
│   └── 英语            └── 学习伙伴          └── 家长面板    │
│       ├── 单词                                              │
│       ├── 听读                                              │
│       └── 测验                                              │
│                                                             │
└─────────────────────────────────────────────────────────────┘
```

### 2.2 学科模块

#### 语文模块

| 功能 | 说明 | 技术方案 |
|------|------|----------|
| **阅读** | 课文、古诗、课外书阅读 | 文本渲染 + TTS朗读 |
| **写字** | 笔顺教学、练字、生字本 | PencilKit + Core Animation |
| **测验** | 听写、填空、阅读理解 | 自定义测验引擎 |

#### 数学模块

| 功能 | 说明 | 技术方案 |
|------|------|----------|
| **学习** | 概念讲解、例题演示 | 交互式内容展示 |
| **练习** | 口算、应用题、计算 | 智能出题 + 手写答题 |
| **测验** | 单元测试、综合测试 | 自动批改 + 错题收集 |

#### 英语模块

| 功能 | 说明 | 技术方案 |
|------|------|----------|
| **单词** | 单词卡片、听写、拼写 | 间隔重复算法 |
| **听读** | 课文朗读、跟读打分 | Speech框架 |
| **测验** | 单词测试、句子填空 | 语音识别评分 |

### 2.3 任务中心

```
任务来源：
├── 手动创建
├── 截图/拍照识别（钉钉消息、课本等）
├── AI智能规划
└── 定期复习提醒

任务类型：
├── 作业（练习册、试卷）
├── 听写（语文生字、英语单词）
├── 背诵（古诗、课文）
├── 阅读（每日阅读任务）
├── 练习（口算、写字）
└── 测验（阶段性测试）
```

### 2.4 资料导入系统

```
┌─────────────────────────────────────────────────────────────┐
│  📸 图片识别流水线                                          │
│                                                             │
│  输入                  处理                  输出            │
│  ─────                ─────                ─────            │
│  ┌─────────┐    ┌─────────────┐    ┌──────────────┐        │
│  │ 截图    │    │ 图片预处理  │    │ 任务创建     │        │
│  │ 拍照    │ →  │ OCR识别     │ →  │ 资料归档     │        │
│  │ 相册    │    │ AI语义理解  │    │ 学习材料生成 │        │
│  └─────────┘    └─────────────┘    └──────────────┘        │
│                                                             │
│  识别能力：                                                  │
│  ├── 钉钉消息截图 → 提取任务信息                            │
│  ├── 课本页面 → 提取课文、生字、知识点                      │
│  ├── 试卷照片 → 识别题目、存入题库                          │
│  ├── 练习册 → 识别作业内容                                  │
│  └── 生字表 → 创建写字练习                                  │
│                                                             │
└─────────────────────────────────────────────────────────────┘
```

### 2.5 成长激励系统

```
🌱 成长花园（核心激励机制）

设计原则：
├── 不是奖惩，而是自然生长
├── 没有惩罚，只有自然结果
├── 培养内在动机，不是外在奖励

实现方式：
┌─────────────────────────────────────────┐
│                                         │
│        🌳 语文树                        │
│       /|\                               │
│      / | \                              │
│     🍎📖✏️                              │
│                                         │
│  学习 = 浇水施肥                        │
│  知识树会慢慢长大、开花、结果           │
│  但不学也不会"死"，只是长得慢           │
│                                         │
│  → 没有压力，只有成长的喜悦             │
│                                         │
└─────────────────────────────────────────┘

学习伙伴（简单的陪伴角色）：
├── 不需要喂养（避免压力）
├── 会说鼓励的话
├── 记住孩子的名字和喜好
├── 学习时陪伴，不打扰
```

### 2.6 守护系统

```
🛡️ 健康守护

时间管理：
├── 专注时间：25分钟
├── 休息提醒：5分钟
├── 每日上限：60分钟（可调整）
└── 到时间温柔提醒，不是强制中断

护眼保护：
├── 柔和配色，大字体
├── 定时提醒：看看远处、眨眨眼
├── 距离检测：太近会提醒
└── 夜间自动锁定

家长面板：
├── 学习进度查看
├── 时间使用报告
├── 任务完成情况
└── 学习数据分析
```

---

## 三、技术架构

### 3.1 技术栈

```
┌─────────────────────────────────────────────────────────────┐
│                        技术选型                             │
├─────────────────────────────────────────────────────────────┤
│                                                             │
│  平台：        iOS / iPadOS（原生开发）                      │
│  语言：        Swift 5.9+                                   │
│  UI框架：      SwiftUI                                      │
│  最低版本：    iOS 17.0                                     │
│                                                             │
│  核心框架：                                                  │
│  ├── PencilKit      手写/绘画                               │
│  ├── Vision         OCR文字识别                             │
│  ├── Core ML        本地AI模型                              │
│  ├── Speech         语音识别/合成                           │
│  ├── AVFoundation   音频播放                                │
│  └── SwiftData      本地数据存储                            │
│                                                             │
│  云服务（后期）：                                            │
│  ├── CloudKit       数据同步                                │
│  ├── OpenAI/Claude  AI分析                                  │
│  └── 自建后端       高级功能                                │
│                                                             │
└─────────────────────────────────────────────────────────────┘
```

### 3.2 项目结构

```
LearningApp/
├── 📱 App/
│   ├── LearningApp.swift           # App入口
│   ├── ContentView.swift           # 主视图
│   └── AppState.swift              # 全局状态
│
├── 📚 Features/
│   ├── Chinese/                    # 语文模块
│   │   ├── Reading/                # 阅读
│   │   │   ├── ReadingView.swift
│   │   │   ├── ArticleView.swift
│   │   │   └── ReadingViewModel.swift
│   │   ├── Writing/                # 写字
│   │   │   ├── WritingView.swift
│   │   │   ├── StrokeOrderView.swift
│   │   │   └── WritingViewModel.swift
│   │   └── Quiz/                   # 测验
│   │       ├── ChineseQuizView.swift
│   │       └── DictationView.swift
│   │
│   ├── Math/                       # 数学模块
│   │   ├── Learning/
│   │   ├── Practice/
│   │   └── Quiz/
│   │
│   ├── English/                    # 英语模块
│   │   ├── Words/
│   │   ├── Listening/
│   │   └── Quiz/
│   │
│   ├── TaskCenter/                 # 任务中心
│   │   ├── TaskListView.swift
│   │   ├── TaskDetailView.swift
│   │   ├── TaskCalendarView.swift
│   │   └── TaskViewModel.swift
│   │
│   ├── Import/                     # 资料导入
│   │   ├── CameraView.swift
│   │   ├── PhotoPickerView.swift
│   │   ├── ImageRecognizer.swift
│   │   └── TaskExtractor.swift
│   │
│   ├── Growth/                     # 成长系统
│   │   ├── GardenView.swift
│   │   ├── TreeView.swift
│   │   ├── CompanionView.swift
│   │   └── AchievementView.swift
│   │
│   └── Guardian/                   # 守护系统
│       ├── TimeManagerView.swift
│       ├── EyeCareService.swift
│       └── ParentDashboard.swift
│
├── 🔧 Core/
│   ├── Services/
│   │   ├── OCRService.swift        # 文字识别服务
│   │   ├── AIService.swift         # AI分析服务
│   │   ├── SpeechService.swift     # 语音服务
│   │   └── SyncService.swift       # 同步服务
│   │
│   ├── Engine/
│   │   ├── QuizEngine.swift        # 测验引擎
│   │   ├── TaskEngine.swift        # 任务引擎
│   │   └── ProgressEngine.swift    # 进度引擎
│   │
│   └── Utilities/
│       ├── Extensions/
│       ├── Helpers/
│       └── Constants.swift
│
├── 💾 Data/
│   ├── Models/
│   │   ├── Subject.swift           # 学科
│   │   ├── Task.swift              # 任务
│   │   ├── Lesson.swift            # 课程
│   │   ├── Character.swift         # 生字
│   │   ├── Word.swift              # 单词
│   │   ├── Quiz.swift              # 测验
│   │   └── Progress.swift          # 进度
│   │
│   ├── Storage/
│   │   ├── SwiftDataManager.swift
│   │   └── FileStorage.swift
│   │
│   └── Repository/
│       ├── TaskRepository.swift
│       ├── LessonRepository.swift
│       └── ProgressRepository.swift
│
├── 🎨 UI/
│   ├── Components/
│   │   ├── CardView.swift
│   │   ├── ProgressBar.swift
│   │   ├── HandwritingCanvas.swift
│   │   └── AudioPlayer.swift
│   │
│   ├── Styles/
│   │   ├── Colors.swift
│   │   ├── Fonts.swift
│   │   └── Theme.swift
│   │
│   └── Animations/
│       ├── StrokeAnimation.swift
│       └── RewardAnimation.swift
│
└── 📦 Resources/
    ├── Assets.xcassets
    ├── Sounds/
    ├── Fonts/
    └── Localization/
```

### 3.3 数据模型

```swift
// 核心数据模型

// 学科
enum Subject: String, Codable {
    case chinese = "语文"
    case math = "数学"
    case english = "英语"
}

// 任务
@Model
class Task {
    var id: UUID
    var title: String
    var subject: Subject
    var type: TaskType          // 作业、听写、背诵、阅读...
    var content: String
    var dueDate: Date?
    var isCompleted: Bool
    var createdAt: Date
    var sourceImage: Data?      // 原始截图/照片

    // 关联
    var relatedLessons: [Lesson]
    var relatedCharacters: [Character]
}

// 课程/文章
@Model
class Lesson {
    var id: UUID
    var title: String
    var subject: Subject
    var grade: Int              // 年级
    var unit: Int               // 单元
    var content: String         // 正文内容
    var audioURL: URL?          // 朗读音频
    var characters: [Character] // 相关生字
    var words: [Word]           // 相关词语
}

// 生字（语文）
@Model
class Character {
    var id: UUID
    var character: String       // 汉字
    var pinyin: String          // 拼音
    var strokeCount: Int        // 笔画数
    var strokeOrder: [String]   // 笔顺数据
    var meanings: [String]      // 释义
    var examples: [String]      // 例词
    var audioURL: URL?          // 发音
}

// 单词（英语）
@Model
class Word {
    var id: UUID
    var word: String            // 单词
    var phonetic: String        // 音标
    var meanings: [String]      // 释义
    var examples: [String]      // 例句
    var audioURL: URL?          // 发音
    var masteryLevel: Int       // 掌握程度 0-5
}

// 学习进度
@Model
class Progress {
    var id: UUID
    var childId: UUID
    var subject: Subject
    var date: Date
    var studyDuration: Int      // 学习时长(分钟)
    var tasksCompleted: Int     // 完成任务数
    var quizScore: Int?         // 测验分数
    var charactersLearned: Int  // 新学生字数
    var wordsLearned: Int       // 新学单词数
}
```

### 3.4 图片识别服务

```swift
// OCR + AI 识别服务

class ImageRecognitionService {
    private let visionService = VisionOCRService()
    private let aiService = AIAnalysisService()

    /// 识别图片内容
    func recognize(image: UIImage) async throws -> RecognitionResult {
        // 1. 图片预处理
        let processedImage = ImageProcessor.enhance(image)

        // 2. OCR文字识别（本地，离线可用）
        let ocrText = try await visionService.recognizeText(in: processedImage)

        // 3. AI语义理解（需联网）
        let analysis = try await aiService.analyze(text: ocrText, image: image)

        return RecognitionResult(
            rawText: ocrText,
            taskInfo: analysis.taskInfo,
            characters: analysis.characters,
            questions: analysis.questions,
            subject: analysis.subject
        )
    }
}

// Vision OCR服务
class VisionOCRService {
    func recognizeText(in image: UIImage) async throws -> String {
        guard let cgImage = image.cgImage else {
            throw OCRError.invalidImage
        }

        let request = VNRecognizeTextRequest()
        request.recognitionLanguages = ["zh-Hans", "en"]
        request.recognitionLevel = .accurate

        let handler = VNImageRequestHandler(cgImage: cgImage)
        try handler.perform([request])

        let observations = request.results ?? []
        return observations
            .compactMap { $0.topCandidates(1).first?.string }
            .joined(separator: "\n")
    }
}

// AI分析服务
class AIAnalysisService {
    func analyze(text: String, image: UIImage) async throws -> AnalysisResult {
        // 调用 OpenAI/Claude API 分析内容
        let prompt = """
        分析以下从图片中识别出的文字内容，提取：
        1. 如果是老师布置的任务：任务类型、学科、具体内容、截止时间
        2. 如果是课本内容：课文标题、生字、词语、知识点
        3. 如果是试卷：题目列表、题型、答案（如有）

        识别文字：
        \(text)
        """

        // 调用AI API
        let response = try await callAI(prompt: prompt)
        return parseResponse(response)
    }
}
```

---

## 四、开发计划

### 4.1 阶段划分

```
Phase 1: 基础框架（MVP）
━━━━━━━━━━━━━━━━━━━━━━
目标：跑通核心流程

├── 项目初始化、架构搭建
├── 基础UI框架（首页、导航）
├── 图片导入 + OCR识别
├── 任务中心（创建、查看、完成）
├── 本地数据存储（SwiftData）
└── 基础守护（时间提醒）

交付物：能拍照识别任务，能管理任务列表


Phase 2: 语文模块
━━━━━━━━━━━━━━━━━━━━━━
目标：完成第一个学科

├── 阅读功能（课文展示、朗读）
├── 写字功能（PencilKit练字）
├── 笔顺动画教学
├── 听写测验
├── 生字本管理
└── 学习进度追踪

交付物：完整的语文学习体验


Phase 3: 数学+英语模块
━━━━━━━━━━━━━━━━━━━━━━
目标：扩展学科

├── 数学练习（口算、应用题）
├── 数学手写答题
├── 英语单词学习
├── 英语听读练习
├── 跨学科任务管理
└── 学习报告

交付物：三科完整学习体验


Phase 4: 成长系统 + 智能化
━━━━━━━━━━━━━━━━━━━━━━
目标：提升体验和智能

├── 成长花园
├── 学习伙伴
├── AI智能规划
├── 个性化推荐
├── 学习数据分析
└── 家长报告

交付物：完整产品体验
```

### 4.2 Phase 1 详细任务

```
Week 1-2: 项目初始化
├── [ ] 创建Xcode项目
├── [ ] 配置项目结构
├── [ ] 设置SwiftData
├── [ ] 定义核心数据模型
├── [ ] 创建基础UI组件
└── [ ] 实现主导航框架

Week 3-4: 图片识别
├── [ ] 相机/相册调用
├── [ ] 图片预处理
├── [ ] Vision OCR集成
├── [ ] AI服务对接
├── [ ] 任务信息提取
└── [ ] 识别结果展示

Week 5-6: 任务中心
├── [ ] 任务列表页面
├── [ ] 任务详情页面
├── [ ] 任务创建流程
├── [ ] 任务状态管理
├── [ ] 任务日历视图
└── [ ] 完成记录

Week 7-8: 守护系统 + 优化
├── [ ] 时间管理功能
├── [ ] 护眼提醒
├── [ ] 基础家长面板
├── [ ] Bug修复
├── [ ] 性能优化
└── [ ] 用户体验打磨
```

---

## 五、设计原则

### 5.1 交互设计

```
为孩子设计：
├── 大按钮、大字体
├── 手势操作简单直观
├── 清晰的视觉反馈
├── 友好的错误提示
└── 有趣的动画效果

为家长设计：
├── 快速导入（3秒内完成）
├── 清晰的进度展示
├── 简洁的数据报告
└── 便捷的设置管理
```

### 5.2 视觉设计

```
配色原则：
├── 主色调：温暖、柔和
├── 避免刺眼的高对比度
├── 区分学科用不同色系
│   ├── 语文：绿色系（自然、成长）
│   ├── 数学：蓝色系（理性、清晰）
│   └── 英语：橙色系（活力、热情）
└── 护眼模式：降低蓝光

字体原则：
├── 正文：系统默认，清晰易读
├── 标题：圆润友好
├── 生字：楷体字帖风格
└── 最小字号：16pt
```

### 5.3 反馈语言

```
正向鼓励（不是评判）：

❌ "答错了！"
✅ "这个有点难，我们再看看？"

❌ "只对了3题"
✅ "已经掌握了3题，继续加油！"

❌ "太慢了"
✅ "慢慢来，不着急"

❌ "必须完成"
✅ "今天想先学哪个？"
```

---

## 六、后续规划

### 6.1 可能的扩展

```
内容扩展：
├── 德育课程（暂缓）
├── 更多年级内容
├── 课外阅读库
└── 名师讲解视频

功能扩展：
├── 多孩子账户
├── 学习社区
├── 家长交流
└── 学校对接

技术扩展：
├── Apple Watch提醒
├── Mac版本
├── 离线AI模型
└── 更强的手写识别
```

### 6.2 数据安全

```
原则：孩子的数据，安全第一

├── 本地优先存储
├── 云同步可选
├── 不收集非必要信息
├── 不接入广告SDK
└── 家长完全控制
```

---

## 七、总结

```
┌─────────────────────────────────────────────────────────────┐
│                                                             │
│  这不只是一个学习App                                         │
│  而是一个陪伴孩子成长的伙伴                                   │
│                                                             │
│  我们相信：                                                  │
│  ├── 学习应该是自然而然的事                                  │
│  ├── 好奇心比分数更重要                                      │
│  ├── 适度使用，健康成长                                      │
│  └── 爸爸的参与，是最好的陪伴                                │
│                                                             │
│  让我们一起，帮助孩子爱上学习 📚                             │
│                                                             │
└─────────────────────────────────────────────────────────────┘
```

---

*文档版本：v1.0*
*创建日期：2026-01-12*
*作者：Claude & 爸爸*
