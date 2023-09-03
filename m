From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] antlr4_13: init at 4.13.0 and set as default
Date: Sun, 03 Sep 2023 13:47:28 +0000
Message-ID: <238543.c1704311383@nixpkgs.nixlore.dev>
In-Reply-To: <238543@nixpkgs.nixlore.dev>
References: <238543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238543#issuecomment-1704311383
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 238543` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- python310Packages.fairseq
- python310Packages.fairseq.dist
- python311Packages.fairseq
- python311Packages.fairseq.dist

  72 packages built:

- antlr
- antlr4_12
- azure-cli
- azure-cli.dist
- baserow
- baserow.dist
- dvc (python310Packages.dvc)
- dvc-with-remotes
- dvc-with-remotes.dist
- dvc.dist (python310Packages.dvc.dist)
- python310Packages.antlr4-python3-runtime
- python310Packages.antlr4-python3-runtime.dist
- python310Packages.detectron2
- python310Packages.detectron2.dist
- python310Packages.dvclive
- python310Packages.dvclive.dist
- python310Packages.effdet
- python310Packages.effdet.dist
- python310Packages.explorerscript
- python310Packages.explorerscript.dist
- python310Packages.hydra-core
- python310Packages.hydra-core.dist
- python310Packages.nocturne
- python310Packages.nocturne.dist
- python310Packages.omegaconf
- python310Packages.omegaconf.dist
- python310Packages.python-fx
- python310Packages.python-fx.dist
- python310Packages.qiling
- python310Packages.qiling.dist
- python310Packages.skytemple-dtef
- python310Packages.skytemple-dtef.dist
- python310Packages.skytemple-files
- python310Packages.skytemple-files.dist
- python310Packages.skytemple-ssb-debugger
- python310Packages.skytemple-ssb-debugger.dist
- python310Packages.unstructured-inference
- python310Packages.unstructured-inference.dist
- python311Packages.antlr4-python3-runtime
- python311Packages.antlr4-python3-runtime.dist
- python311Packages.detectron2
- python311Packages.detectron2.dist
- python311Packages.dvc
- python311Packages.dvc.dist
- python311Packages.dvclive
- python311Packages.dvclive.dist
- python311Packages.effdet
- python311Packages.effdet.dist
- python311Packages.explorerscript
- python311Packages.explorerscript.dist
- python311Packages.hydra-core
- python311Packages.hydra-core.dist
- python311Packages.nocturne
- python311Packages.nocturne.dist
- python311Packages.omegaconf
- python311Packages.omegaconf.dist
- python311Packages.python-fx
- python311Packages.python-fx.dist
- python311Packages.qiling
- python311Packages.qiling.dist
- python311Packages.skytemple-dtef
- python311Packages.skytemple-dtef.dist
- python311Packages.skytemple-files
- python311Packages.skytemple-files.dist
- python311Packages.skytemple-ssb-debugger
- python311Packages.skytemple-ssb-debugger.dist
- python311Packages.unstructured-inference
- python311Packages.unstructured-inference.dist
- skytemple
- skytemple.dist
- surelog
- unstructured-api
