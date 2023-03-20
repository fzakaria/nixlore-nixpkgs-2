From: "KiruyaMomochi" <KiruyaMomochi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lemmy: 1.7.1 -> 1.7.2
Date: Mon, 20 Mar 2023 21:45:19 +0000
Message-ID: <222250.rc1142708016@nixpkgs.nixlore.dev>
In-Reply-To: <222250.patch.dfd50ba07b82@nixpkgs.nixlore.dev>
References: <222250@nixpkgs.nixlore.dev> <222250.patch.dfd50ba07b82@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222250#discussion_r1142708016
X-GitHub-Login: KiruyaMomochi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/lemmy/pin.json b/pkgs/servers/web-apps/lemmy/pin.json
> @@ -1,7 +1,7 @@
> [...]
> -  "serverCargoSha256": "sha256-uVqRuOSr5Smjpe/HUhIebrBaxJNdMOzHrtQkzTKsLC8=",
> -  "uiSha256": "sha256-JehU0Bk0S1qjYRlQSQzQOYSLUScDAAbKp8O9zH40XRc=",
> -  "uiYarnDepsSha256": "sha256-AeY6k1qkubTefUofq9ISzXq3huNWHoSpQFFRgCMdFhQ="
> +  "version": "0.17.2",
> +  "serverSha256": "sha256-QhInIdDMz6XRM4WlWk2TV3sutv7cqhLYM7Cbqy7+FRc=",
> +  "serverCargoSha256": "sha256-AC6EP612uaeGfqHbrHrz89h0tsNlMceEg6GxEsm1QMA=",
> +  "uiSha256": "sha256-MZ9zrosVNGI2O09s4Ov7P2uxvznftaidmQ3/Wm82PNY=",
> +  "uiYarnDepsSha256": "       For full logs, run 'nix log /nix/store/19qj807ibi36y5mvz8p6rdby49a846kc-offline.drv'."

error: unknown hash algorithm '       For full logs, run 'nix log /nix/store/19qj807ibi36y5mvz8p6rdby49a846kc'
