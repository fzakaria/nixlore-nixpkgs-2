From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] palemoon: 29.0.1 -> 29.1.0
Date: Tue, 09 Mar 2021 15:19:12 +0000
Message-ID: <115352.c794035282@nixpkgs.nixlore.dev>
In-Reply-To: <115352@nixpkgs.nixlore.dev>
References: <115352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115352#issuecomment-794035282
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport to stable: #115551

> palemoon could use some split output:

Iunno if it's interesting enough to keep around. Since it's based on FF it's prolly unneeded SDK stuff.
https://github.com/NixOS/nixpkgs/blob/1c7f02b0b9f115ccbc122ce39ae99debc1af857a/pkgs/applications/networking/browsers/firefox/common.nix#L294-L296
