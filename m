From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tensorflow: 2.11.1 -> 2.13.0
Date: Mon, 25 Sep 2023 11:03:58 +0000
Message-ID: <255998.c1733443657@nixpkgs.nixlore.dev>
In-Reply-To: <255998@nixpkgs.nixlore.dev>
References: <255998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255998#issuecomment-1733443657
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 255998` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  22 packages marked as broken and skipped:

- python310Packages.distrax
- python310Packages.distrax.dist
- python310Packages.dm-sonnet
- python310Packages.dm-sonnet.dist
- python310Packages.elegy
- python310Packages.elegy.dist
- python310Packages.rlax
- python310Packages.rlax.dist
- python310Packages.scikit-tda
- python310Packages.scikit-tda.dist
- python310Packages.tensorflow-datasets
- python310Packages.tensorflow-datasets.dist
- python310Packages.treex
- python310Packages.treex.dist
- python311Packages.distrax
- python311Packages.distrax.dist
- python311Packages.elegy
- python311Packages.elegy.dist
- python311Packages.rlax
- python311Packages.rlax.dist
- python311Packages.treex
- python311Packages.treex.dist

  82 packages failed to build:

- frigate
- gpt2tc
- libtensorflow (libtensorflow.python)
- python310Packages.arviz
- python310Packages.arviz.dist
- python310Packages.bambi
- python310Packages.bambi.dist
- python310Packages.baselines
- python310Packages.baselines.dist
- python310Packages.cleanlab
- python310Packages.cleanlab.dist
- python310Packages.dalle-mini
- python310Packages.dalle-mini.dist
- python310Packages.edward
- python310Packages.edward.dist
- python310Packages.flax
- python310Packages.flax.dist
- python310Packages.gpt-2-simple
- python310Packages.gpt-2-simple.dist
- python310Packages.mhcflurry
- python310Packages.mhcflurry.dist
- python310Packages.n3fit
- python310Packages.n3fit.dist
- python310Packages.numpyro
- python310Packages.numpyro.dist
- python310Packages.pot
- python310Packages.pot.dist
- python310Packages.pymc
- python310Packages.pymc.dist
- python310Packages.tensorflow (python310Packages.tensorflow-build ,python310Packages.tensorflowWithoutCuda)
- python310Packages.tensorflow.dist (python310Packages.tensorflow-build.dist ,python310Packages.tensorflowWithoutCuda.dist)
- python310Packages.tensorflow-probability
- python310Packages.tensorflow-probability.dist
- python310Packages.tensorflowWithCuda
- python310Packages.tensorflowWithCuda.dist
- python310Packages.tf2onnx
- python310Packages.tf2onnx.dist
- python310Packages.tflearn
- python310Packages.tflearn.dist
- python310Packages.trfl
- python310Packages.trfl.dist
- python310Packages.umap-learn
- python310Packages.umap-learn.dist
- python310Packages.vqgan-jax
- python310Packages.vqgan-jax.dist
- python311Packages.baselines
- python311Packages.baselines.dist
- python311Packages.cleanlab
- python311Packages.cleanlab.dist
- python311Packages.dalle-mini
- python311Packages.dalle-mini.dist
- python311Packages.edward
- python311Packages.edward.dist
- python311Packages.flax
- python311Packages.flax.dist
- python311Packages.gpt-2-simple
- python311Packages.gpt-2-simple.dist
- python311Packages.mhcflurry
- python311Packages.mhcflurry.dist
- python311Packages.n3fit
- python311Packages.n3fit.dist
- python311Packages.numpyro
- python311Packages.numpyro.dist
- python311Packages.pot
- python311Packages.pot.dist
- python311Packages.tensorflow (python311Packages.tensorflow-build ,python311Packages.tensorflowWithoutCuda)
- python311Packages.tensorflow.dist (python311Packages.tensorflow-build.dist ,python311Packages.tensorflowWithoutCuda.dist)
- python311Packages.tensorflow-probability
- python311Packages.tensorflow-probability.dist
- python311Packages.tensorflowWithCuda
- python311Packages.tensorflowWithCuda.dist
- python311Packages.tf2onnx
- python311Packages.tf2onnx.dist
- python311Packages.tflearn
- python311Packages.tflearn.dist
- python311Packages.trfl
- python311Packages.trfl.dist
- python311Packages.vqgan-jax
- python311Packages.vqgan-jax.dist
- tests.pkg-config.defaultPkgConfigPackages.tensorflow
- tts
- tts.dist

  28 packages built:

- libretranslate (python310Packages.libretranslate)
- libretranslate.dist (python310Packages.libretranslate.dist)
- python310Packages.argos-translate-files
- python310Packages.argos-translate-files.dist
- python310Packages.argostranslate
- python310Packages.argostranslate.dist
- python310Packages.ctranslate2
- python310Packages.ctranslate2.dist
- python310Packages.faster-whisper
- python310Packages.faster-whisper.dist
- python310Packages.translatehtml
- python310Packages.translatehtml.dist
- python311Packages.argos-translate-files
- python311Packages.argos-translate-files.dist
- python311Packages.argostranslate
- python311Packages.argostranslate.dist
- python311Packages.ctranslate2
- python311Packages.ctranslate2.dist
- python311Packages.faster-whisper
- python311Packages.faster-whisper.dist
- python311Packages.libretranslate
- python311Packages.libretranslate.dist
- python311Packages.translatehtml
- python311Packages.translatehtml.dist
- whisper-ctranslate2
- whisper-ctranslate2.dist
- wyoming-faster-whisper
- wyoming-faster-whisper.dist
