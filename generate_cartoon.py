# generate_cartoon.py
import torch
import torch.nn as nn
from torchvision import transforms
from PIL import Image
import os
import time


class Generator(nn.Module):
    def __init__(self, nz=100, ngf=64, nc=3):
        super(Generator, self).__init__()
        self.main = nn.Sequential(
            nn.ConvTranspose2d(nz, ngf * 8, 4, 1, 0, bias=False),
            nn.BatchNorm2d(ngf * 8),
            nn.ReLU(True),
            nn.ConvTranspose2d(ngf * 8, ngf * 4, 4, 2, 1, bias=False),
            nn.BatchNorm2d(ngf * 4),
            nn.ReLU(True),
            nn.ConvTranspose2d(ngf * 4, ngf * 2, 4, 2, 1, bias=False),
            nn.BatchNorm2d(ngf * 2),
            nn.ReLU(True),
            nn.ConvTranspose2d(ngf * 2, ngf, 4, 2, 1, bias=False),
            nn.BatchNorm2d(ngf),
            nn.ReLU(True),
            nn.ConvTranspose2d(ngf, nc, 5, 2, 2, bias=False),
            nn.Tanh()
        )

    def forward(self, input):
        return self.main(input)


def generate_cartoon():
    device = torch.device("cuda" if torch.cuda.is_available() else "cpu")
    netG = Generator(nz=100, ngf=64, nc=3).to(device)
    netG.load_state_dict(torch.load("generator.pth", map_location=device))
    netG.eval()

    noise = torch.randn(1, 100, 1, 1, device=device)
    with torch.no_grad():
        fake = netG(noise).detach().cpu()
    fake_img = (fake[0] + 1) / 2.0
    img_pil = transforms.ToPILImage()(fake_img)

    # ✅ 生成唯一文件名：dcgan_年月日_时分秒.png
    timestamp = time.strftime("%Y%m%d_%H%M%S")
    filename = f"dcgan_{timestamp}.png"
    output_path = os.path.join("static", "output", filename)

    os.makedirs(os.path.dirname(output_path), exist_ok=True)
    img_pil.save(output_path)
    return filename  # 只返回文件名，不带路径