# app.py
from flask import Flask, render_template, jsonify
import os
import time
from generate_cartoon import generate_cartoon
from generate_stylegan3 import generate_stylegan3

app = Flask(__name__)

# 确保输出目录存在
os.makedirs('static/output', exist_ok=True)

@app.route('/')
def index():
    return render_template('index.html')

@app.route('/generate/dcgan')
def run_dcgan():
    try:
        print("开始生成动漫人像...")
        filename = generate_cartoon()
        print(f"生成完成，文件名: {filename}")
        # ✅ 只返回纯文件名，不带路径、不带时间戳
        return jsonify({
            "success": True,
            "img_url": filename,
            "model": "DCGAN"
        })
    except Exception as e:
        print(f"生成出错: {e}")
        return jsonify({
            "success": False,
            "error": str(e),
            "model": "DCGAN"
        })

@app.route('/generate/stylegan3')
def run_stylegan3():
    try:
        print("开始生成StyleGAN3图片...")
        filename = generate_stylegan3()
        print(f"生成完成，文件名: {filename}")
        # ✅ 只返回纯文件名
        return jsonify({
            "success": True,
            "img_url": filename,
            "model": "StyleGAN3"
        })
    except Exception as e:
        print(f"生成出错: {e}")
        return jsonify({
            "success": False,
            "error": str(e),
            "model": "StyleGAN3"
        })

if __name__ == '__main__':
    # 生产环境使用环境变量PORT，开发环境使用5000
    import os
    port = int(os.environ.get('PORT', 5000))
    debug = os.environ.get('DEBUG', 'False') == 'True'
    app.run(host='0.0.0.0', port=port, debug=debug)