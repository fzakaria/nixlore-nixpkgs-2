From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] python3Packages.pikepdf: add patch for CVE-2021-29421
Date: Sun, 18 Apr 2021 17:25:05 +0000
Message-ID: <119787.rc615428871@nixpkgs.nixlore.dev>
In-Reply-To: <119787.patch.47b18dfd36b8@nixpkgs.nixlore.dev>
References: <119787@nixpkgs.nixlore.dev> <119787.patch.47b18dfd36b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119787#discussion_r615428871
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pikepdf/default.nix b/pkgs/development/python-modules/pikepdf/default.nix
> @@ -2,6 +2,7 @@
>  , buildPythonPackage
>  , defusedxml
>  , fetchPypi
> +, fetchpatch

```suggestion
```
