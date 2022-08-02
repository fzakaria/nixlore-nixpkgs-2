From: "kilianar" <kilianar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beauty-line-icon-theme: 0.0.1 -> 0.0.4
Date: Tue, 02 Aug 2022 11:06:07 +0000
Message-ID: <179812.c1202339515@nixpkgs.nixlore.dev>
In-Reply-To: <179812@nixpkgs.nixlore.dev>
References: <179812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179812#issuecomment-1202339515
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm sorry that i didn't check the hash after rebasing. But I don't see the reason for the new hash, because the file wasn't changed by the rebase, as indicated by running
```shell
git diff fc21d9d 2ad144e pkgs/data/icons/beauty-line-icon-theme/default.nix
```
