From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appflowy: init at 0.0.2
Date: Mon, 03 Jan 2022 23:22:13 +0000
Message-ID: <153333.rc777750801@nixpkgs.nixlore.dev>
In-Reply-To: <153333.patch.79e65cb57db2@nixpkgs.nixlore.dev>
References: <153333@nixpkgs.nixlore.dev> <153333.patch.79e65cb57db2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153333#discussion_r777750801
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/appflowy/default.nix b/pkgs/applications/office/appflowy/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +  lib,
> +  fetchzip,
> +  autoPatchelfHook,
> +  makeWrapper,
> +  copyDesktopItems,
> +  makeDesktopItem,
> +
> +  # Dynamic libs

```suggestion
```

Unneeded comment
