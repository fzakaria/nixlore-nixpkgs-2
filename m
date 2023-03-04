From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/profiles: optimize base and minimal profiles
Date: Sat, 04 Mar 2023 10:40:26 +0000
Message-ID: <219354.c1454694957@nixpkgs.nixlore.dev>
In-Reply-To: <219354@nixpkgs.nixlore.dev>
References: <219354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219354#issuecomment-1454694957
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Used is maximum compression - https://github.com/NixOS/nixpkgs/blob/master/nixos/lib/make-squashfs.nix#L8
