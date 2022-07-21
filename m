From: "CajuM" <CajuM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Waydroid Can Break NixOS Including all Previus Generations.
Date: Thu, 21 Jul 2022 16:51:04 +0000
Message-ID: <182279.c1191719241@nixpkgs.nixlore.dev>
In-Reply-To: <182279@nixpkgs.nixlore.dev>
References: <182279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/182279#issuecomment-1191719241
X-GitHub-Login: CajuM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure if this is a bug with NixOS, we could put a warning on the wiki to avoid installing waydroid before installing NixOS? But then again, any extra mounts before `nixos-generate-config` would do the same thing.
