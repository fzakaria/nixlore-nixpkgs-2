From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.wandb: 0.15.5 -> 0.15.9; remove broken tensorflow from nativeCheckInputs
Date: Sat, 02 Sep 2023 17:40:44 +0000
Message-ID: <252976.c1703897507@nixpkgs.nixlore.dev>
In-Reply-To: <252976@nixpkgs.nixlore.dev>
References: <252976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252976#issuecomment-1703897507
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 252976` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages failed to build:

- pentestgpt
- pentestgpt.dist
- python310Packages.langchain
- python310Packages.langchain.dist
- python310Packages.textnets
- python310Packages.textnets.dist
- python311Packages.textnets
- python311Packages.textnets.dist

  42 packages built:

- openai-full
- openai-full.dist
- python310Packages.fastai
- python310Packages.fastai.dist
- python310Packages.gradio
- python310Packages.gradio.dist
- python310Packages.k-diffusion
- python310Packages.k-diffusion.dist
- python310Packages.skrl
- python310Packages.skrl.dist
- python310Packages.spacy
- python310Packages.spacy-loggers
- python310Packages.spacy-loggers.dist
- python310Packages.spacy-lookups-data
- python310Packages.spacy-lookups-data.dist
- python310Packages.spacy-transformers
- python310Packages.spacy-transformers.dist
- python310Packages.spacy.dist
- python310Packages.textacy
- python310Packages.textacy.dist
- python310Packages.wandb
- python310Packages.wandb.dist
- python311Packages.fastai
- python311Packages.fastai.dist
- python311Packages.gradio
- python311Packages.gradio.dist
- python311Packages.k-diffusion
- python311Packages.k-diffusion.dist
- python311Packages.skrl
- python311Packages.skrl.dist
- python311Packages.spacy
- python311Packages.spacy-loggers
- python311Packages.spacy-loggers.dist
- python311Packages.spacy-lookups-data
- python311Packages.spacy-lookups-data.dist
- python311Packages.spacy-transformers
- python311Packages.spacy-transformers.dist
- python311Packages.spacy.dist
- python311Packages.textacy
- python311Packages.textacy.dist
- python311Packages.wandb
- python311Packages.wandb.dist
