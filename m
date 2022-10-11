From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Plasma 5.26.0, KDE Frameworks 5.99
Date: Tue, 11 Oct 2022 13:04:11 +0000
Message-ID: <191357.rc992300229@nixpkgs.nixlore.dev>
In-Reply-To: <191357.patch.13961bf28e4e@nixpkgs.nixlore.dev>
References: <191357@nixpkgs.nixlore.dev> <191357.patch.13961bf28e4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191357#discussion_r992300229
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/plasma-5/libksysguard/default.nix b/pkgs/desktops/plasma-5/libksysguard/default.nix
> @@ -1,9 +1,27 @@
> [...]
> +, qtscript
> +, qtwebengine
> +, qtx11extras
> +, libnl
> +, libpcap
> +, qtsensors
> +, lm_sensors
> +,

```suggestion
```
