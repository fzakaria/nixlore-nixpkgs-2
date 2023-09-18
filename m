From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.onnx: switch to protobuf 4.x
Date: Mon, 18 Sep 2023 19:55:45 +0000
Message-ID: <255077.c1724278711@nixpkgs.nixlore.dev>
In-Reply-To: <255077@nixpkgs.nixlore.dev>
References: <255077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255077#issuecomment-1724278711
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 255077` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  22 packages marked as broken and skipped:

- piper-train
- piper-train.dist
- python310Packages.faster-whisper
- python310Packages.faster-whisper.dist
- python310Packages.insightface
- python310Packages.insightface.dist
- python310Packages.piper-phonemize
- python310Packages.piper-phonemize.dist
- python310Packages.tf2onnx
- python310Packages.tf2onnx.dist
- python310Packages.unstructured-inference
- python310Packages.unstructured-inference.dist
- python311Packages.faster-whisper
- python311Packages.faster-whisper.dist
- python311Packages.insightface
- python311Packages.insightface.dist
- python311Packages.piper-phonemize
- python311Packages.piper-phonemize.dist
- python311Packages.tf2onnx
- python311Packages.tf2onnx.dist
- whisper-ctranslate2
- whisper-ctranslate2.dist

  51 packages failed to build:

- deface
- deface.dist
- easyocr (python310Packages.easyocr)
- easyocr.dist (python310Packages.easyocr.dist)
- onnxruntime
- onnxruntime.dev
- onnxruntime.dist
- python310Packages.fastembed
- python310Packages.fastembed.dist
- python310Packages.ffcv
- python310Packages.ffcv.dist
- python310Packages.invisible-watermark
- python310Packages.invisible-watermark.dist
- python310Packages.mmcv
- python310Packages.mmcv.dist
- python310Packages.onnx
- python310Packages.onnx.dist
- python310Packages.onnxconverter-common
- python310Packages.onnxconverter-common.dist
- python310Packages.onnxmltools
- python310Packages.onnxmltools.dist
- python310Packages.onnxruntime
- python310Packages.onnxruntime-tools
- python310Packages.onnxruntime-tools.dist
- python310Packages.onnxruntime.dist
- python310Packages.pytorch-pfn-extras
- python310Packages.pytorch-pfn-extras.dist
- python310Packages.skl2onnx
- python310Packages.skl2onnx.dist
- python311Packages.easyocr
- python311Packages.easyocr.dist
- python311Packages.fastembed
- python311Packages.fastembed.dist
- python311Packages.invisible-watermark
- python311Packages.invisible-watermark.dist
- python311Packages.mmcv
- python311Packages.mmcv.dist
- python311Packages.onnx
- python311Packages.onnx.dist
- python311Packages.onnxconverter-common
- python311Packages.onnxconverter-common.dist
- python311Packages.onnxmltools
- python311Packages.onnxmltools.dist
- python311Packages.onnxruntime
- python311Packages.onnxruntime-tools
- python311Packages.onnxruntime-tools.dist
- python311Packages.onnxruntime.dist
- python311Packages.pytorch-pfn-extras
- python311Packages.pytorch-pfn-extras.dist
- python311Packages.skl2onnx
- python311Packages.skl2onnx.dist
