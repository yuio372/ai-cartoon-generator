import torch

# 加载模型权重（不依赖模型结构）
state_dict = torch.load("generator.pth", map_location="cpu")

# 打印每一层的名称和权重形状
for name, param in state_dict.items():
    print(f"{name}: {param.shape}")