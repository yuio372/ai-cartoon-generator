# 🎨 AI卡通头像生成器

基于深度学习的动漫风格图像生成系统，支持 DCGAN 和 StyleGAN3 两种模型。

## ✨ 功能特性

- 🎯 **DCGAN模型**：快速生成多样化的卡通头像
- 🎨 **StyleGAN3模型**：高质量、高分辨率的精细图像生成
- ⚡ **GPU加速**：支持CUDA加速，快速生成
- 📱 **响应式设计**：完美适配PC和移动端
- 🎨 **现代UI**：渐变背景、动画效果、玻璃拟态设计

## 🚀 快速开始

### 本地运行

```bash
# 克隆项目
git clone <your-repo-url>
cd dcgan_cartoon

# 安装依赖
pip install -r requirements.txt

# 运行应用
python app.py
```

访问 `http://localhost:5000` 即可使用。

## 📦 项目结构

```
dcgan_cartoon/
├── app.py                      # Flask应用主文件
├── generate_cartoon.py         # DCGAN生成逻辑
├── generate_stylegan3.py       # StyleGAN3生成逻辑
├── generator.pth               # DCGAN模型权重
├── network-snapshot-1600.pkl   # StyleGAN3模型权重
├── templates/
│   └── index.html             # 前端页面
├── static/
│   └── output/                # 生成图片存储目录
└── requirements.txt           # 依赖列表
```

## 🎮 使用方法

1. 点击 **DCGAN生成** 或 **StyleGAN3生成** 按钮
2. 等待10-30秒，AI正在创作
3. 查看生成的卡通头像
4. 点击下载按钮保存图片

### 键盘快捷键

- `D` - DCGAN生成
- `S` - StyleGAN3生成
- `R` - 重新生成

## 🛠️ 技术栈

- **后端**：Flask, PyTorch
- **前端**：HTML5, CSS3, JavaScript
- **AI模型**：DCGAN, StyleGAN3
- **UI库**：Font Awesome

## 📄 许可证

MIT License

## 🤝 贡献

欢迎提交 Issue 和 Pull Request！
