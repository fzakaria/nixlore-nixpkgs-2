From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos.photoprism: Rotating images fails.
Date: Mon, 14 Aug 2023 21:26:37 +0000
Message-ID: <249120.c1678091395@nixpkgs.nixlore.dev>
In-Reply-To: <249120@nixpkgs.nixlore.dev>
References: <249120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249120#issuecomment-1678091395
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think having a normal user is a better way to fix this for all permission problems.
I should define an id for the user as well in https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/misc/ids.nix, and so on. Any PR fixing this is more then welcome.
