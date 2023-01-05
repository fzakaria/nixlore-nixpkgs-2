From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] New python packages batch
Date: Thu, 05 Jan 2023 00:25:00 +0000
Message-ID: <207420.rc1061990376@nixpkgs.nixlore.dev>
In-Reply-To: <207420.patch.9c9c1bc9a91d@nixpkgs.nixlore.dev>
References: <207420@nixpkgs.nixlore.dev> <207420.patch.9c9c1bc9a91d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207420#discussion_r1061990376
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-import-export/default.nix b/pkgs/development/python-modules/django-import-export/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +, buildPythonPackage
> +, python
> +, chardet
> +, django
> +, diff-match-patch
> +, pytz
> +, tablib
> +}:

```suggestion
}:

```
