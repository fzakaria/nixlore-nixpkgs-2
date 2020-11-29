From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] factorio: add update script
Date: Sun, 29 Nov 2020 00:53:49 +0000
Message-ID: <105296.rc532125313@nixpkgs.nixlore.dev>
In-Reply-To: <105296.patch.2c8f7755d40d@nixpkgs.nixlore.dev>
References: <105296@nixpkgs.nixlore.dev> <105296.patch.2c8f7755d40d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105296#discussion_r532125313
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/factorio/versions.json b/pkgs/games/factorio/versions.json
> @@ -0,0 +1,58 @@
> +{
> +  "x86_64-linux": {
> +    "alpha": {

```suggestion
    "experimental": {
```
