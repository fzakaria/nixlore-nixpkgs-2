From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.wandb: relax protobuf version
Date: Tue, 04 Oct 2022 20:14:58 +0000
Message-ID: <194351.c1267526861@nixpkgs.nixlore.dev>
In-Reply-To: <194351@nixpkgs.nixlore.dev>
References: <194351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194351#issuecomment-1267526861
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 194351` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  10 packages failed to build:

- openai (python310Packages.openai)
- python310Packages.dalle-mini
- python310Packages.spacy
- python310Packages.spacy-transformers
- python310Packages.textacy
- python39Packages.dalle-mini
- python39Packages.openai
- python39Packages.spacy
- python39Packages.spacy-transformers
- python39Packages.textacy

  4 packages built:

- python310Packages.spacy-loggers
- python310Packages.wandb
- python39Packages.spacy-loggers
- python39Packages.wandb
