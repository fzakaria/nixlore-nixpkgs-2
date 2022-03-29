From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openai: add python3Packages.wandb dependency
Date: Tue, 29 Mar 2022 03:57:28 +0000
Message-ID: <165158.c1081374490@nixpkgs.nixlore.dev>
In-Reply-To: <165158@nixpkgs.nixlore.dev>
References: <165158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165158#issuecomment-1081374490
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Result of `nixpkgs-review pr 165158` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)
> 
> 6 packages built:

How are you getting this result? When I run `nixpkgs-review pr 165158` on aarch64-darwin it's starts trying to build hundreds (thousands?) of packages, including everything from coreutils to llvm. Am I missing something?
