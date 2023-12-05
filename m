From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_17: init
Date: Tue, 05 Dec 2023 16:20:55 +0000
Message-ID: <258614.c1841131580@nixpkgs.nixlore.dev>
In-Reply-To: <258614@nixpkgs.nixlore.dev>
References: <258614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258614#issuecomment-1841131580
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@RossComputerGuy: [ofborg](https://gist.githubusercontent.com/GrahamcOfBorg/4ef9f5c9ffa23b24b753016220ce4c2b/raw/2d08cda7dcba2bbd1cf5ded7838ed06d3efe2643/Output%2520path%2520comparison) is unhappy.

Looks like it's a bad path:

```
error: getting status of '/var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/mr-est/ofborg-evaluator-5/pkgs/development/compilers/llvm/rocm': No such file or directory
```
