From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] markdown-anki-decks: init at 1.0.0
Date: Mon, 14 Jun 2021 12:31:15 +0000
Message-ID: <126782.rc650903627@nixpkgs.nixlore.dev>
In-Reply-To: <126782.patch.9bc2a2e2651b@nixpkgs.nixlore.dev>
References: <126782@nixpkgs.nixlore.dev> <126782.patch.9bc2a2e2651b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126782#discussion_r650903627
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/markdown-anki-decks/default.nix b/pkgs/tools/misc/markdown-anki-decks/default.nix
> @@ -0,0 +1,46 @@
> +{
> +  lib,
> +  python3,
> +}:

```suggestion
{ lib
, python3
}:
```
