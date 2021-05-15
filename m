From: "ymatsiuk" <ymatsiuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] neovide: init at ba42855
Date: Sat, 15 May 2021 08:20:04 +0000
Message-ID: <122998.c841621401@nixpkgs.nixlore.dev>
In-Reply-To: <122998@nixpkgs.nixlore.dev>
References: <122998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122998#issuecomment-841621401
X-GitHub-Login: ymatsiuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It doesn't work for me on: 
```bash
❯ vulkaninfo | grep GPU
WARNING: lavapipe is not a conformant vulkan implementation, testing use only.
		GPU id = 0 (Intel(R) Xe Graphics (TGL GT2))
		GPU id = 1 (llvmpipe (LLVM 11.1.0, 256 bits))
```
