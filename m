From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] itm-tools: init at 2019-11-15
Date: Mon, 06 Jul 2020 09:43:17 +0000
Message-ID: <91552.rc450106340@nixpkgs.nixlore.dev>
In-Reply-To: <91552.patch.ff12fe96d184@nixpkgs.nixlore.dev>
References: <91552@nixpkgs.nixlore.dev> <91552.patch.ff12fe96d184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91552#discussion_r450106340
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -3158,6 +3158,12 @@
>      githubId = 131599;
>      name = "Martin Weinelt";
>    };
> +  hh = {

Please add yourself in a separate commit with the message

```
maintainers: add hh
```
