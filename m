From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] onnxruntime: 1.13.1 -> 1.15.1 and build on Darwin
Date: Sun, 14 May 2023 15:45:44 +0000
Message-ID: <226734.c1546928390@nixpkgs.nixlore.dev>
In-Reply-To: <226734@nixpkgs.nixlore.dev>
References: <226734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226734#issuecomment-1546928390
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 226734` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  16 packages failed to build:

- aitrack
- larynx
- larynx-train (python310Packages.larynx-train)
- larynx-train.dist (python310Packages.larynx-train.dist)
- obs-studio-plugins.obs-backgroundremoval
- onnxruntime
- onnxruntime.dev
- onnxruntime.dist
- python310Packages.invisible-watermark
- python310Packages.invisible-watermark.dist
- python310Packages.mmcv
- python310Packages.mmcv.dist
- python310Packages.onnxruntime
- python310Packages.onnxruntime.dist
- python311Packages.onnxruntime
- python311Packages.onnxruntime.dist
