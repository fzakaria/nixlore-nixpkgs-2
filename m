From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.torch-bin: 1.13.1 -> 2.0.0
Date: Fri, 21 Apr 2023 18:26:42 +0000
Message-ID: <227420.c1518194272@nixpkgs.nixlore.dev>
In-Reply-To: <227420@nixpkgs.nixlore.dev>
References: <227420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227420#issuecomment-1518194272
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 227420` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages failed to build:

- python310Packages.torchvision-bin
- python310Packages.torchvision-bin.dist
- python311Packages.openai-triton-bin
- python311Packages.openai-triton-bin.dist
- python311Packages.torch-bin
- python311Packages.torch-bin.dist
- python311Packages.torchaudio-bin
- python311Packages.torchaudio-bin.dist

  10 packages built:

- python310Packages.openai-triton-bin
- python310Packages.openai-triton-bin.dist
- python310Packages.torch-bin
- python310Packages.torch-bin.dist
- python310Packages.torchaudio-bin
- python310Packages.torchaudio-bin.dist
- python310Packages.trainer
- python310Packages.trainer.dist
- tts
- tts.dist
