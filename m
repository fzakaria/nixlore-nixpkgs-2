From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.mlflow: fix build
Date: Thu, 04 May 2023 03:01:00 +0000
Message-ID: <229782.c1534018805@nixpkgs.nixlore.dev>
In-Reply-To: <229782@nixpkgs.nixlore.dev>
References: <229782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229782#issuecomment-1534018805
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 229782` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  20 packages failed to build:

- mlflow-server
- mlflow-server.dist
- openai-full
- openai-full.dist
- python310Packages.dalle-mini
- python310Packages.dalle-mini.dist
- python310Packages.fastai
- python310Packages.fastai.dist
- python310Packages.spacy
- python310Packages.spacy-loggers
- python310Packages.spacy-loggers.dist
- python310Packages.spacy-transformers
- python310Packages.spacy-transformers.dist
- python310Packages.spacy.dist
- python310Packages.textacy
- python310Packages.textacy.dist
- python310Packages.textnets
- python310Packages.textnets.dist
- python310Packages.wandb
- python310Packages.wandb.dist

  6 packages built:

- dbx
- dbx.dist
- python310Packages.mlflow
- python310Packages.mlflow.dist
- python311Packages.mlflow
- python311Packages.mlflow.dist
