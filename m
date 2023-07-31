From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] onnxruntime: 1.13.1 -> 1.15.1 and build on Darwin
Date: Mon, 31 Jul 2023 11:13:55 +0000
Message-ID: <226734.c1658164362@nixpkgs.nixlore.dev>
In-Reply-To: <226734@nixpkgs.nixlore.dev>
References: <226734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226734#issuecomment-1658164362
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 226734` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- python311Packages.faster-whisper
- python311Packages.faster-whisper.dist
- python311Packages.tf2onnx
- python311Packages.tf2onnx.dist

  2 packages failed to build:

- python311Packages.mmcv
- python311Packages.mmcv.dist

  33 packages built:

- aitrack
- livecaptions
- obs-studio-plugins.obs-backgroundremoval
- onnxruntime
- onnxruntime.dev
- onnxruntime.dist
- piper-train (python310Packages.piper-train)
- piper-train.dist (python310Packages.piper-train.dist)
- piper-tts
- python310Packages.faster-whisper
- python310Packages.faster-whisper.dist
- python310Packages.insightface
- python310Packages.insightface.dist
- python310Packages.invisible-watermark
- python310Packages.invisible-watermark.dist
- python310Packages.mmcv
- python310Packages.mmcv.dist
- python310Packages.onnxruntime
- python310Packages.onnxruntime.dist
- python310Packages.tf2onnx
- python310Packages.tf2onnx.dist
- python310Packages.unstructured-inference
- python310Packages.unstructured-inference.dist
- python311Packages.insightface
- python311Packages.insightface.dist
- python311Packages.invisible-watermark
- python311Packages.invisible-watermark.dist
- python311Packages.onnxruntime
- python311Packages.onnxruntime.dist
- python311Packages.unstructured-inference
- python311Packages.unstructured-inference.dist
- whisper-ctranslate2
- whisper-ctranslate2.dist
