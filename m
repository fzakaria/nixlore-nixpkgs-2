From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs-prune-snapshots: init at 1.1.0
Date: Sun, 09 Aug 2020 18:13:01 +0000
Message-ID: <94955.rc467612549@nixpkgs.nixlore.dev>
In-Reply-To: <94955@nixpkgs.nixlore.dev>
References: <94955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94955#discussion_r467612549
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -9243,7 +9243,7 @@
>    };
>    ymarkus = {
>      name = "Yannick Markus";
> -    email = "nixpkgs@ymarkus.dev";

this should be a separate commit:
```
maintainers: update ymarkus email
```
