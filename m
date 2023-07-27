From: "aprilthepink" <aprilthepink@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Calckey
Date: Thu, 27 Jul 2023 11:38:00 +0000
Message-ID: <217248.c1653441795@nixpkgs.nixlore.dev>
In-Reply-To: <217248@nixpkgs.nixlore.dev>
References: <217248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/217248#issuecomment-1653441795
X-GitHub-Login: aprilthepink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

no this will not be possible afaik. as they chose to use pnpm which is atm completly incompatible with nix. there is no working pnpm2nix. Already tried this myself. I will look into packaging the fork Iceshrimp tho, as they now switched back to yarn it seems, which is packageable
