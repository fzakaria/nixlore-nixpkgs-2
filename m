From: "tinybeachthor" <tinybeachthor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nix eval` cannot evaluate any package
Date: Mon, 26 Oct 2020 11:05:10 +0000
Message-ID: <100863.c716476364@nixpkgs.nixlore.dev>
In-Reply-To: <100863@nixpkgs.nixlore.dev>
References: <100863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100863#issuecomment-716476364
X-GitHub-Login: tinybeachthor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still getting this on nix version: `nix (Nix) 3.0pre20201020_e0ca98c`

Adding `--raw` crashes with:
```
error: --- TypeError --------------------------------------------------- nix
cannot coerce a set to a string
```
