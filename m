From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Luarocks pyupdater
Date: Thu, 05 Aug 2021 12:51:32 +0000
Message-ID: <132473.rc683422528@nixpkgs.nixlore.dev>
In-Reply-To: <132473.patch.b02c26519027@nixpkgs.nixlore.dev>
References: <132473@nixpkgs.nixlore.dev> <132473.patch.b02c26519027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132473#discussion_r683422528
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/pluginupdate.py b/maintainers/scripts/pluginupdate.py
> @@ -195,21 +203,46 @@ def __init__(
>          name: str,
>          root: Path,
>          get_plugins: str,
> +        # TODO modifier pour accepter un plugin

TODO: traduire
