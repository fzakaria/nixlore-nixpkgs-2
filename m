From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `rocm-llvm-llvm` build failure on x86_64-linux as of `852f4bea`
Date: Mon, 08 May 2023 07:59:09 +0000
Message-ID: <230608.c1537921119@nixpkgs.nixlore.dev>
In-Reply-To: <230608@nixpkgs.nixlore.dev>
References: <230608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230608#issuecomment-1537921119
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`/nix/store/0l09gpc2xpadn5qfbanaisllibacijfz-binutils-2.40/bin/ld: final link failed: No space left on device`

Not really an issue after Hydra caches everything, I guess?
