From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add headphones-toolbox to nixpkgs
Date: Wed, 06 Sep 2023 20:20:31 +0000
Message-ID: <253680.rc1317791436@nixpkgs.nixlore.dev>
In-Reply-To: <253680.patch.afc4e83f6caa@nixpkgs.nixlore.dev>
References: <253680@nixpkgs.nixlore.dev> <253680.patch.afc4e83f6caa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253680#discussion_r1317791436
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/headphones-toolbox/default.nix b/pkgs/applications/audio/headphones-toolbox/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +, fetchurl
> +, autoPatchelfHook
> +, wrapGAppsHook
> +, webkitgtk
> +, glib-networking
> +, libappindicator
> +, libayatana-appindicator
> +, gst_all_1

```suggestion
, webkitgtk
```
