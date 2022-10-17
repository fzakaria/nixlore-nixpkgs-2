From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] re2: switch to CMake
Date: Mon, 17 Oct 2022 11:54:01 +0000
Message-ID: <196123.c1280737856@nixpkgs.nixlore.dev>
In-Reply-To: <196123@nixpkgs.nixlore.dev>
References: <196123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196123#issuecomment-1280737856
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, I've changed the target branch and now ofborg gets this:
```
error: building of '/nix/store/05bx6ql14syldhylnywgn3k80spsdxgv-llvm-11.1.0.drv!lib,out' from .drv file timed out after 3600 seconds
```
I'm not sure how to proceed from here.
