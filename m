From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wapp: init at 1.0
Date: Wed, 17 May 2023 10:36:19 +0000
Message-ID: <231178.c1551151006@nixpkgs.nixlore.dev>
In-Reply-To: <231178@nixpkgs.nixlore.dev>
References: <231178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231178#issuecomment-1551151006
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you want to fetch a single file with `fetchurl`, you may need to set `dontUnpack = true`.
and then would you please change the commit message to `wapp: init at unstable-2023-05-05`?
