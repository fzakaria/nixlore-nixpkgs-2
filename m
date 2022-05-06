From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] SPIRV-LLVM-Translator: Add llvm-spirv tool; libclc: 11.0.1 -> 12.0.1
Date: Fri, 06 May 2022 11:28:12 +0000
Message-ID: <162603.c1119517934@nixpkgs.nixlore.dev>
In-Reply-To: <162603@nixpkgs.nixlore.dev>
References: <162603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162603#issuecomment-1119517934
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I direct pushed https://github.com/NixOS/nixpkgs/commit/5ee3e9f434e1cb1263c331e95d0b3d3bb384e3ec to staging to fix the eval, sorry I did not really read the changes here, please take a look at  #171784, thanks!

```
attribute 'makeFlags' at /var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/mr-est/ofborg-evaluator-5/pkgs/development/compilers/spirv-llvm-translator/default.nix:40:3 already defined at /var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/mr-est/ofborg-evaluator-5/pkgs/development/compilers/spirv-llvm-translator/default.nix:28:3
```
