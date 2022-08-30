From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] twingate: init at 1.0.60
Date: Tue, 30 Aug 2022 16:07:18 +0000
Message-ID: <144455.rc958675398@nixpkgs.nixlore.dev>
In-Reply-To: <144455.patch.3abe0af96b10@nixpkgs.nixlore.dev>
References: <144455@nixpkgs.nixlore.dev> <144455.patch.3abe0af96b10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144455#discussion_r958675398
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/twingate/default.nix b/pkgs/applications/networking/twingate/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +, dbus
> +, fetchurl
> +, lib
> +, libnl
> +, udev
> +, cryptsetup
> +, stdenv
> +, pkgs

```suggestion
```
