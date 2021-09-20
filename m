From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] cozy-drive: Add Cozy Drive package.
Date: Mon, 20 Sep 2021 23:03:09 +0000
Message-ID: <138730.rc712571853@nixpkgs.nixlore.dev>
In-Reply-To: <138730.patch.dfd8ae950c3a@nixpkgs.nixlore.dev>
References: <138730@nixpkgs.nixlore.dev> <138730.patch.dfd8ae950c3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138730#discussion_r712571853
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2111.section.md b/nixos/doc/manual/release-notes/rl-2111.section.md
> @@ -264,6 +264,8 @@ subsonic-compatible api. Available as [navidrome](#opt-services.navidrome.enable
>  
>  - The `isabelle` package has been upgraded from 2020 to 2021
>  
> +- The `cozy-drive` package has been added. v3.29.0.
> +

```suggestion
```

I don't think this change is significant to over 99% of the users and so does not require a changelog entry. Also we usually only announce new package if they are really important to a big group of users.
