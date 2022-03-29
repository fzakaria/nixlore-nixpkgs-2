From: "malob" <malob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openai: add python3Packages.wandb dependency
Date: Tue, 29 Mar 2022 03:42:46 +0000
Message-ID: <165158.c1081368843@nixpkgs.nixlore.dev>
In-Reply-To: <165158@nixpkgs.nixlore.dev>
References: <165158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165158#issuecomment-1081368843
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 165158` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  6 packages marked as broken and skipped:

- python310Packages.spacy
- python310Packages.spacy-transformers
- python310Packages.textacy
- python39Packages.spacy
- python39Packages.spacy-transformers
- python39Packages.textacy

  6 packages built:

- openai (python39Packages.openai)
- python310Packages.openai
- python310Packages.spacy-loggers
- python310Packages.wandb
- python39Packages.spacy-loggers
- python39Packages.wandb
