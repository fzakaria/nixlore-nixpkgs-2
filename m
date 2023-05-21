From: "erdnaxe" <erdnaxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: linuxKernel.kernels.linux_5_4_hardened
Date: Sun, 21 May 2023 18:36:04 +0000
Message-ID: <233268.c1556253386@nixpkgs.nixlore.dev>
In-Reply-To: <233268@nixpkgs.nixlore.dev>
References: <233268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/233268#issuecomment-1556253386
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

linuxKernel.kernels.linux_5_4_hardened was introduced in 3af43aa8792e654f77f3e63749a6d0f5b948fb70 and seems to build fine at this commit. I am going to `git bisect` from this point.
