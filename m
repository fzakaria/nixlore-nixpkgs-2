From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.torch{audio, vision}: update
Date: Wed, 17 May 2023 18:57:34 +0000
Message-ID: <232412.c1551903354@nixpkgs.nixlore.dev>
In-Reply-To: <232412@nixpkgs.nixlore.dev>
References: <232412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232412#issuecomment-1551903354
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 232412` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  71 packages failed to build:

- openai-full
- openai-full.dist
- python310Packages.ax
- python310Packages.ax.dist
- python310Packages.bambi
- python310Packages.bambi.dist
- python310Packages.botorch
- python310Packages.botorch.dist
- python310Packages.dalle-mini
- python310Packages.dalle-mini.dist
- python310Packages.deepwave
- python310Packages.deepwave.dist
- python310Packages.elegy
- python310Packages.elegy.dist
- python310Packages.fastai
- python310Packages.fastai.dist
- python310Packages.flammkuchen
- python310Packages.flammkuchen.dist
- python310Packages.gpytorch
- python310Packages.gpytorch.dist
- python310Packages.langchain
- python310Packages.langchain.dist
- python310Packages.linear_operator
- python310Packages.linear_operator.dist
- python310Packages.pymanopt
- python310Packages.pymanopt.dist
- python310Packages.pytorch-metric-learning
- python310Packages.pytorch-metric-learning.dist
- python310Packages.pywick
- python310Packages.pywick.dist
- python310Packages.qiskit
- python310Packages.qiskit-machine-learning
- python310Packages.qiskit-machine-learning.dist
- python310Packages.qiskit.dist
- python310Packages.sfepy
- python310Packages.sfepy.dist
- python310Packages.shap
- python310Packages.shap.dist
- python310Packages.skorch
- python310Packages.skorch.dist
- python310Packages.skrl
- python310Packages.skrl.dist
- python310Packages.slicer
- python310Packages.slicer.dist
- python310Packages.spacy
- python310Packages.spacy-loggers
- python310Packages.spacy-loggers.dist
- python310Packages.spacy-transformers
- python310Packages.spacy-transformers.dist
- python310Packages.spacy.dist
- python310Packages.stytra
- python310Packages.stytra.dist
- python310Packages.textacy
- python310Packages.textacy.dist
- python310Packages.textnets
- python310Packages.textnets.dist
- python310Packages.timm
- python310Packages.timm.dist
- python310Packages.tiny-cuda-nn
- python310Packages.torchWithCuda
- python310Packages.torchWithCuda.dev
- python310Packages.torchWithCuda.dist
- python310Packages.torchWithCuda.lib
- python310Packages.torchWithRocm
- python310Packages.torchWithRocm.dev
- python310Packages.torchWithRocm.dist
- python310Packages.torchWithRocm.lib
- python310Packages.treex
- python310Packages.treex.dist
- python310Packages.wandb
- python310Packages.wandb.dist

  112 packages built:

- easyocr (python310Packages.easyocr)
- easyocr.dist (python310Packages.easyocr.dist)
- khoj
- khoj.dist
- larynx-train (python310Packages.larynx-train)
- larynx-train.dist (python310Packages.larynx-train.dist)
- openai-whisper (python310Packages.openai-whisper)
- openai-whisper.dist (python310Packages.openai-whisper.dist)
- pianotrans
- pianotrans.dist
- python310Packages.accelerate
- python310Packages.accelerate.dist
- python310Packages.apptools
- python310Packages.apptools.dist
- python310Packages.arviz
- python310Packages.arviz.dist
- python310Packages.bitsandbytes
- python310Packages.bitsandbytes.dist
- python310Packages.blosc2
- python310Packages.blosc2.dist
- python310Packages.boxx
- python310Packages.boxx.dist
- python310Packages.bpycv
- python310Packages.bpycv.dist
- python310Packages.clip
- python310Packages.clip.dist
- python310Packages.deepdish
- python310Packages.deepdish.dist
- python310Packages.envisage
- python310Packages.envisage.dist
- python310Packages.ezyrb
- python310Packages.ezyrb.dist
- python310Packages.ffcv
- python310Packages.ffcv.dist
- python310Packages.grad-cam
- python310Packages.grad-cam.dist
- python310Packages.ignite
- python310Packages.ignite.dist
- python310Packages.invisible-watermark
- python310Packages.invisible-watermark.dist
- python310Packages.kornia
- python310Packages.kornia.dist
- python310Packages.lion-pytorch
- python310Packages.lion-pytorch.dist
- python310Packages.manifest-ml
- python310Packages.manifest-ml.dist
- python310Packages.mayavi
- python310Packages.mayavi.dist
- python310Packages.mmcv
- python310Packages.mmcv.dist
- python310Packages.monai
- python310Packages.monai.dist
- python310Packages.nianet
- python310Packages.nianet.dist
- python310Packages.pandas-stubs
- python310Packages.pandas-stubs.dist
- python310Packages.peft
- python310Packages.peft.dist
- python310Packages.piano-transcription-inference
- python310Packages.piano-transcription-inference.dist
- python310Packages.pydmd
- python310Packages.pydmd.dist
- python310Packages.pymc
- python310Packages.pymc.dist
- python310Packages.pyro-ppl
- python310Packages.pyro-ppl.dist
- python310Packages.pytorch-lightning
- python310Packages.pytorch-lightning.dist
- python310Packages.pytorch-pfn-extras
- python310Packages.pytorch-pfn-extras.dist
- python310Packages.rising
- python310Packages.rising.dist
- python310Packages.safetensors
- python310Packages.safetensors.dist
- python310Packages.sentence-transformers
- python310Packages.sentence-transformers.dist
- python310Packages.stanza
- python310Packages.stanza.dist
- python310Packages.tables
- python310Packages.tables.dist
- python310Packages.tensorboardx
- python310Packages.tensorboardx.dist
- python310Packages.test-tube
- python310Packages.test-tube.dist
- python310Packages.torch (python310Packages.torchWithoutCuda ,python310Packages.torchWithoutRocm)
- python310Packages.torch-tb-profiler
- python310Packages.torch-tb-profiler.dist
- python310Packages.torch.dev (python310Packages.torchWithoutCuda.dev ,python310Packages.torchWithoutRocm.dev)
- python310Packages.torch.dist (python310Packages.torchWithoutCuda.dist ,python310Packages.torchWithoutRocm.dist)
- python310Packages.torch.lib (python310Packages.torchWithoutCuda.lib ,python310Packages.torchWithoutRocm.lib)
- python310Packages.torchaudio
- python310Packages.torchaudio.dist
- python310Packages.torchgpipe
- python310Packages.torchgpipe.dist
- python310Packages.torchinfo
- python310Packages.torchinfo.dist
- python310Packages.torchio
- python310Packages.torchio.dist
- python310Packages.torchlibrosa
- python310Packages.torchlibrosa.dist
- python310Packages.torchmetrics
- python310Packages.torchmetrics.dist
- python310Packages.torchvision
- python310Packages.torchvision.dist
- python310Packages.trainer
- python310Packages.trainer.dist
- python310Packages.ttach
- python310Packages.ttach.dist
- python310Packages.zcs
- python310Packages.zcs.dist
- tts
- tts.dist
