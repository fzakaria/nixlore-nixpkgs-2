From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ssh: Fix environment variable parsing
Date: Tue, 07 Jan 2025 17:54:37 +0000
Message-ID: <177503.c2575906131@nixpkgs.nixlore.dev>
In-Reply-To: <177503@nixpkgs.nixlore.dev>
References: <177503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177503#issuecomment-2575906131
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you please update your PR. I think your solution is easier to understand and is also used in home manager:
https://github.com/nix-community/home-manager/blob/20665c6efa83d71020c8730f26706258ba5c6b2a/nixos/default.nix#L80
