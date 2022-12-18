From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] media-types: init at 10.1.0
Date: Sun, 18 Dec 2022 11:21:01 +0000
Message-ID: <203433.c1356776846@nixpkgs.nixlore.dev>
In-Reply-To: <203433@nixpkgs.nixlore.dev>
References: <203433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203433#issuecomment-1356776846
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If these need to be changed it should be done in [the NixOS module](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/web-servers/nginx/default.nix#L147-L157).

These changes are required first:
https://github.com/NixOS/nixpkgs/pull/188002
https://github.com/NixOS/nixpkgs/pull/187994
