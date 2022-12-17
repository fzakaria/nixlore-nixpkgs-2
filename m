From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] maui-shell: init at 0.5.6
Date: Sat, 17 Dec 2022 10:15:40 +0000
Message-ID: <205800.rc1051379889@nixpkgs.nixlore.dev>
In-Reply-To: <205800@nixpkgs.nixlore.dev>
References: <205800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205800#discussion_r1051379889
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/maui/default.nix b/pkgs/desktops/maui/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +      plasma-nm bluedevil kdelibs4support plasma-pa bluez-qt
> +      maui-core
> +      mauiman
> +      cask-server
> +  ];
> +
> +  enableParallelBuilding = true;
> +

```suggestion
```
set by cmake
