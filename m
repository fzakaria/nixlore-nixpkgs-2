From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] calamares: fix calamares modules, add nixos modules, and add new iso
Date: Sun, 01 May 2022 01:03:41 +0000
Message-ID: <161788.rc862410344@nixpkgs.nixlore.dev>
In-Reply-To: <161788.patch.67b5b4cabfee@nixpkgs.nixlore.dev>
References: <161788@nixpkgs.nixlore.dev> <161788.patch.67b5b4cabfee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161788#discussion_r862410344
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/cd-dvd/installation-cd-graphical-calamares.nix b/nixos/modules/installer/cd-dvd/installation-cd-graphical-calamares.nix
> @@ -0,0 +1,20 @@
> +# This module adds the calamares inetaller to the basic graphical NixOS

```suggestion
# This module adds the calamares installer to the basic graphical NixOS
```
