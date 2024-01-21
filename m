From: "cbourjau" <cbourjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] onnxruntime: 1.15.1 -> 1.16.3
Date: Sun, 21 Jan 2024 10:13:48 +0000
Message-ID: <258392.c1902581415@nixpkgs.nixlore.dev>
In-Reply-To: <258392@nixpkgs.nixlore.dev>
References: <258392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258392#issuecomment-1902581415
X-GitHub-Login: cbourjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 258392` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- python311Packages.tf2onnx
- python311Packages.tf2onnx.dist
- python312Packages.onnxruntime
- python312Packages.onnxruntime.dist

  4 packages failed to build:

- python311Packages.fastembed
- python311Packages.fastembed.dist
- python311Packages.mmcv
- python311Packages.mmcv.dist

  15 packages built:

- deface
- deface.dist
- onnxruntime
- onnxruntime.dev
- onnxruntime.dist
- piper-phonemize
- piper-tts
- python311Packages.insightface
- python311Packages.insightface.dist
- python311Packages.onnxruntime
- python311Packages.onnxruntime.dist
- python311Packages.piper-phonemize
- python311Packages.piper-phonemize.dist
- python312Packages.piper-phonemize
- python312Packages.piper-phonemize.dist
