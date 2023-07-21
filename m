From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nc4nix: apply patch to fix invalid lock entries, update nextcloud packages
Date: Fri, 21 Jul 2023 10:23:10 +0000
Message-ID: <239542.c1645355916@nixpkgs.nixlore.dev>
In-Reply-To: <239542@nixpkgs.nixlore.dev>
References: <239542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239542#issuecomment-1645355916
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks good so far. See no issues in the generated stable releases, only one app `memories` is missing after applying the patch

![image](https://github.com/NixOS/nixpkgs/assets/757752/9089f994-1f4c-4522-99ab-d2858f3d5313)

Maybe because the unstable release is lower than the stable release? https://apps.nextcloud.com/apps/memories

![image](https://github.com/NixOS/nixpkgs/assets/757752/4363f639-fdc7-40b4-8988-3424b1de37f4)
