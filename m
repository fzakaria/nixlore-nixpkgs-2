From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tensorflow: 2.11.1 -> 2.13.0
Date: Mon, 16 Oct 2023 13:40:49 +0000
Message-ID: <255998.c1764509680@nixpkgs.nixlore.dev>
In-Reply-To: <255998@nixpkgs.nixlore.dev>
References: <255998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255998#issuecomment-1764509680
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 255998` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  15 packages marked as broken and skipped:

- frigate
- python310Packages.n3fit
- python310Packages.n3fit.dist
- python310Packages.scikit-tda
- python310Packages.scikit-tda.dist
- python310Packages.tensorflow-probability
- python310Packages.tensorflow-probability.dist
- python310Packages.trfl
- python310Packages.trfl.dist
- python311Packages.n3fit
- python311Packages.n3fit.dist
- python311Packages.tensorflow-probability
- python311Packages.tensorflow-probability.dist
- python311Packages.trfl
- python311Packages.trfl.dist

  40 packages failed to build:

- libtensorflow (libtensorflow.python)
- python310Packages.baselines
- python310Packages.baselines.dist
- python310Packages.cleanlab
- python310Packages.cleanlab.dist
- python310Packages.edward
- python310Packages.edward.dist
- python310Packages.gpt-2-simple
- python310Packages.gpt-2-simple.dist
- python310Packages.mhcflurry
- python310Packages.mhcflurry.dist
- python310Packages.pot
- python310Packages.pot.dist
- python310Packages.tensorflow (python310Packages.tensorflow-build ,python310Packages.tensorflowWithoutCuda)
- python310Packages.tensorflow.dist (python310Packages.tensorflow-build.dist ,python310Packages.tensorflowWithoutCuda.dist)
- python310Packages.tf2onnx
- python310Packages.tf2onnx.dist
- python310Packages.tflearn
- python310Packages.tflearn.dist
- python310Packages.umap-learn
- python310Packages.umap-learn.dist
- python311Packages.baselines
- python311Packages.baselines.dist
- python311Packages.cleanlab
- python311Packages.cleanlab.dist
- python311Packages.edward
- python311Packages.edward.dist
- python311Packages.gpt-2-simple
- python311Packages.gpt-2-simple.dist
- python311Packages.mhcflurry
- python311Packages.mhcflurry.dist
- python311Packages.pot
- python311Packages.pot.dist
- python311Packages.tensorflow (python311Packages.tensorflow-build ,python311Packages.tensorflowWithoutCuda)
- python311Packages.tensorflow.dist (python311Packages.tensorflow-build.dist ,python311Packages.tensorflowWithoutCuda.dist)
- python311Packages.tf2onnx
- python311Packages.tf2onnx.dist
- python311Packages.tflearn
- python311Packages.tflearn.dist
- tests.pkg-config.defaultPkgConfigPackages.tensorflow
