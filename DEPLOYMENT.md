# 🚀 部署指南

将AI卡通头像生成器发布到互联网的完整指南。

---

## 📋 部署前准备

### 1. 检查项目文件

确保以下文件存在：
- ✅ `app.py` - Flask应用
- ✅ `requirements.txt` - 依赖列表
- ✅ `generator.pth` - DCGAN模型（约80MB）
- ✅ `network-snapshot-1600.pkl` - StyleGAN3模型（约500MB）
- ✅ `templates/index.html` - 前端页面
- ✅ `Procfile` - 部署配置
- ✅ `.gitignore` - Git忽略文件

### 2. 测试本地运行

```bash
pip install -r requirements.txt
python app.py
```

访问 `http://localhost:5000` 确保一切正常。

---

## 🎯 方案一：Render.com 部署（推荐）

**优点**：免费额度、自动部署、简单易用

### 步骤：

#### 1. 推送代码到 GitHub

```bash
# 初始化 Git 仓库
git init

# 添加所有文件
git add .

# 提交
git commit -m "Initial commit: AI Cartoon Generator"

# 关联远程仓库（替换为你的GitHub仓库地址）
git remote add origin https://github.com/your-username/ai-cartoon-generator.git

# 推送到GitHub
git push -u origin main
```

⚠️ **注意**：如果模型文件太大（>100MB），需要使用 Git LFS：

```bash
# 安装 Git LFS
git lfs install

# 追踪大文件
git lfs track "*.pth"
git lfs track "*.pkl"

# 添加 .gitattributes
git add .gitattributes

# 重新提交
git add .
git commit -m "Add large model files with Git LFS"
git push
```

#### 2. 在 Render 上部署

1. 访问 [render.com](https://render.com)
2. 使用 GitHub 账号登录
3. 点击 **New +** → **Web Service**
4. 连接你的 GitHub 仓库
5. 配置如下：

```
Name: ai-cartoon-generator
Environment: Python
Build Command: pip install -r requirements.txt
Start Command: gunicorn app:app --bind 0.0.0.0:$PORT --timeout 120
```

6. 选择 **Free** 计划
7. 点击 **Create Web Service**
8. 等待部署完成（约5-10分钟）

部署成功后，你会得到一个网址：`https://ai-cartoon-generator.onrender.com`

---

## 🤗 方案二：Hugging Face Spaces

**优点**：免费GPU支持、专为AI模型设计

### 步骤：

#### 1. 创建 app_hf.py（Gradio版本）

```python
import gradio as gr
import torch
from generate_cartoon import Generator
from generate_stylegan3 import generate_stylegan3_image
from PIL import Image
import os

def generate_dcgan():
    device = torch.device("cuda" if torch.cuda.is_available() else "cpu")
    netG = Generator(nz=100, ngf=64, nc=3).to(device)
    netG.load_state_dict(torch.load("generator.pth", map_location=device))
    netG.eval()
    
    noise = torch.randn(1, 100, 1, 1, device=device)
    with torch.no_grad():
        fake = netG(noise).detach().cpu()
    fake_img = (fake[0] + 1) / 2.0
    
    from torchvision import transforms
    img_pil = transforms.ToPILImage()(fake_img)
    return img_pil

def generate_stylegan():
    # 实现StyleGAN3生成逻辑
    return generate_stylegan3_image()

# 创建Gradio界面
with gr.Blocks(theme=gr.themes.Soft()) as demo:
    gr.Markdown("# 🎨 AI卡通头像生成器")
    gr.Markdown("一键生成独一无二的动漫风格头像")
    
    with gr.Tab("DCGAN"):
        btn_dcgan = gr.Button("生成DCGAN头像", variant="primary")
        output_dcgan = gr.Image(label="生成结果")
        btn_dcgan.click(generate_dcgan, outputs=output_dcgan)
    
    with gr.Tab("StyleGAN3"):
        btn_stylegan = gr.Button("生成StyleGAN3头像", variant="primary")
        output_stylegan = gr.Image(label="生成结果")
        btn_stylegan.click(generate_stylegan, outputs=output_stylegan)

demo.launch()
```

#### 2. 上传到 Hugging Face

1. 访问 [huggingface.co/spaces](https://huggingface.co/spaces)
2. 创建新 Space
3. 选择 **Gradio** SDK
4. 上传你的代码和模型
5. 自动部署

---

## ☁️ 方案三：Railway.app

**优点**：$5免费额度、快速部署

### 步骤：

1. 访问 [railway.app](https://railway.app)
2. 使用 GitHub 登录
3. **New Project** → **Deploy from GitHub repo**
4. 选择你的仓库
5. Railway 会自动检测配置并部署

---

## 🇨🇳 方案四：国内云服务商

### 阿里云 / 腾讯云

#### 1. 购买云服务器

- **配置推荐**：2核4G，带GPU更佳
- **系统**：Ubuntu 20.04

#### 2. 部署步骤

```bash
# SSH连接服务器
ssh root@your-server-ip

# 更新系统
apt update && apt upgrade -y

# 安装Python和依赖
apt install python3 python3-pip git -y

# 克隆项目
git clone https://github.com/your-username/ai-cartoon-generator.git
cd ai-cartoon-generator

# 安装依赖
pip3 install -r requirements.txt

# 安装Nginx
apt install nginx -y

# 配置Nginx反向代理
cat > /etc/nginx/sites-available/ai-cartoon << 'EOF'
server {
    listen 80;
    server_name your-domain.com;

    location / {
        proxy_pass http://127.0.0.1:5000;
        proxy_set_header Host $host;
        proxy_set_header X-Real-IP $remote_addr;
    }
}
EOF

# 启用配置
ln -s /etc/nginx/sites-available/ai-cartoon /etc/nginx/sites-enabled/
nginx -t
systemctl restart nginx

# 使用Gunicorn运行（后台）
nohup gunicorn app:app --bind 0.0.0.0:5000 --timeout 120 &
```

#### 3. 配置域名（可选）

1. 在域名服务商添加 A 记录，指向服务器IP
2. 等待DNS生效（5-30分钟）
3. 访问 `http://your-domain.com`

---

## 📊 方案对比

| 方案 | 价格 | GPU | 难度 | 推荐度 |
|------|------|-----|------|--------|
| **Render** | 免费 | ❌ | ⭐ | ⭐⭐⭐⭐⭐ |
| **Hugging Face** | 免费 | ✅ | ⭐⭐ | ⭐⭐⭐⭐⭐ |
| **Railway** | $5/月额度 | ❌ | ⭐ | ⭐⭐⭐⭐ |
| **阿里云** | ¥100+/月 | 可选 | ⭐⭐⭐ | ⭐⭐⭐ |

---

## ⚠️ 常见问题

### 1. 模型文件太大无法上传？

**解决方案**：
- 使用 Git LFS
- 或在部署后下载模型：
```python
import gdown
gdown.download('https://drive.google.com/file/d/YOUR_FILE_ID', 'generator.pth')
```

### 2. 内存不足？

**解决方案**：
- 使用更大的实例
- 减小模型尺寸
- 使用模型量化

### 3. 生成速度慢？

**解决方案**：
- 使用GPU实例（Hugging Face Spaces）
- 添加请求队列
- 实现结果缓存

### 4. 免费额度用完了？

**解决方案**：
- Render: 750小时/月免费，通常够用
- Railway: 升级到付费计划
- Hugging Face: 始终免费

---

## 🎉 部署成功后

1. 测试所有功能
2. 分享链接给朋友
3. 在GitHub README添加在线演示链接
4. 考虑添加访问统计

---

## 📞 需要帮助？

- GitHub Issues: 提交问题
- Email: your-email@example.com
- 文档: [完整文档链接]

---

**祝部署顺利！🚀**
