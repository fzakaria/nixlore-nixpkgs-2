From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uniscan: init at 6.3
Date: Tue, 23 Aug 2022 16:27:39 +0000
Message-ID: <185017.c1224310168@nixpkgs.nixlore.dev>
In-Reply-To: <185017@nixpkgs.nixlore.dev>
References: <185017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185017#issuecomment-1224310168
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be nice to split ui and cli into two seperate nix-files in the same directory. Like OpenSnitch
```
ls pkgs/tools/networking/opensnitch/
daemon.nix
ui.nix
```
What do you think?
