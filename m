From: "Alizter" <Alizter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.transformers: 4.26.1 -> 4.27.4
Date: Sun, 26 Mar 2023 03:53:11 +0000
Message-ID: <212711.c1483987063@nixpkgs.nixlore.dev>
In-Reply-To: <212711@nixpkgs.nixlore.dev>
References: <212711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212711#issuecomment-1483987063
X-GitHub-Login: Alizter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 212711` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages failed to build:

- python310Packages.dalle-mini
- python310Packages.dalle-mini.dist
- python310Packages.shap
- python310Packages.shap.dist
- python310Packages.spacy-transformers
- python310Packages.spacy-transformers.dist
- python310Packages.vqgan-jax
- python310Packages.vqgan-jax.dist

  12 packages built:

- khoj
- khoj.dist
- openai-whisper (python310Packages.openai-whisper)
- openai-whisper.dist (python310Packages.openai-whisper.dist)
- python310Packages.sentence-transformers
- python310Packages.sentence-transformers.dist
- python310Packages.stanza
- python310Packages.stanza.dist
- python310Packages.transformers
- python310Packages.transformers.dist
- python311Packages.transformers
- python311Packages.transformers.dist
