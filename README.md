# 词书清洗工具

一个用于清洗和处理词汇列表的简单工具，适用于词汇学习。

目前仅支持单词后需添加逗号的软件（如百词斩）

## 功能特性

- 移除单词中的括号及其内容
- 移除项目符号和特殊字符
- 去除每个单词的空白字符
- 支持将单词分割到多个输出文件
- 保留 UTF-8 编码

## 使用方法

### 方法一：运行批处理文件（推荐）

```batch
clean_words.bat input_file.txt [output_file.txt]
```

**示例：**
```batch
clean_words.bat words.txt cleaned_words.txt
```

运行后会提示输入每个输出文件的单词数量：
- 输入 `500` 可将 3000 个单词分成 6 个文件，每个文件 500 个单词
- 直接按回车键则将所有单词保存到一个文件中

### 方法二：直接运行 PowerShell 脚本

```powershell
powershell -ExecutionPolicy Bypass -File clean_words.ps1 input_file.txt output_file.txt [words_per_file]
```

**示例：**
```powershell
powershell -ExecutionPolicy Bypass -File clean_words.ps1 words.txt cleaned_words.txt 500
```

## 参数说明

| 参数 | 说明 | 必填 |
|------|------|------|
| `input_file` | 输入词汇列表文件的路径 | 是 |
| `output_file` | 输出文件的路径 | 是 |
| `words_per_file` | 每个输出文件的单词数量（可选） | 否 |

## 项目结构

```
├── clean_words.ps1    # PowerShell 清洗脚本
├── clean_words.bat    # 批处理包装器，方便执行
├── 新建 文本文档.txt    # 示例输入词汇列表（约 3500 个单词）
└── cleaned_*.txt      # 生成的输出文件
```

## 工作原理

1. **读取输入**：脚本读取输入文件的所有行
2. **清洗处理**：每一行经过以下处理：
   - 移除括号内容：`word (meaning)` → `word`
   - 移除项目符号（•）
   - 去除首尾空白字符
3. **过滤空行**：移除空行
4. **输出结果**：
   - 如果指定了 `words_per_file`，单词会被分割到多个文件
   - 否则，所有单词用逗号连接后保存到一个文件

## 需求

- Windows PowerShell（Windows 系统自带）
- 无需额外依赖

## 示例

**输入：**
```
mosquito
forbid (to order not to do something)
expand
```

**输出：**
```
mosquito, forbid, expand
```

## 许可

本项目仅供个人使用。
