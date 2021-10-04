From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pantheon.switchboard-plug-parental-controls: init at 8.0.1
Date: Mon, 04 Oct 2021 08:37:22 +0000
Message-ID: <140430.rc721152793@nixpkgs.nixlore.dev>
In-Reply-To: <140430.patch.4104e0ff642e@nixpkgs.nixlore.dev>
References: <140430@nixpkgs.nixlore.dev> <140430.patch.4104e0ff642e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140430#discussion_r721152793
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/pantheon/apps/switchboard-plugs/parental-controls/default.nix b/pkgs/desktops/pantheon/apps/switchboard-plugs/parental-controls/default.nix
> @@ -0,0 +1,69 @@
> +{ lib, stdenv

```suggestion
{ lib
, stdenv
```
