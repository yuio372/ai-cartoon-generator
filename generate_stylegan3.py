# generate_stylegan3.py
import sys
import os

project_root = os.path.dirname(__file__)
sys.path.insert(0, os.path.join(project_root, 'stylegan3'))

import torch
import numpy as np
from PIL import Image
import legacy
import time


def generate_stylegan3():
    device = torch.device('cuda' if torch.cuda.is_available() else 'cpu')
    with open('network-snapshot-1600.pkl', 'rb') as f:
        G = legacy.load_network_pkl(f)['G_ema'].to(device)
    G.eval()

    z = torch.randn([1, G.z_dim]).to(device)
    with torch.no_grad():
        img = G(z, None, truncation_psi=0.7)
    img_uint8 = (img.permute(0, 2, 3, 1) * 127.5 + 128).clamp(0, 255).to(torch.uint8)
    img_np = img_uint8[0].cpu().numpy()
    pil_img = Image.fromarray(img_np, 'RGB')

    # ✅ 生成唯一文件名：stylegan3_年月日_时分秒.png
    timestamp = time.strftime("%Y%m%d_%H%M%S")
    filename = f"stylegan3_{timestamp}.png"
    output_path = os.path.join("static", "output", filename)

    os.makedirs(os.path.dirname(output_path), exist_ok=True)
    pil_img.save(output_path)
    return filename