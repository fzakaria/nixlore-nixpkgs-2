From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nginx: validate config at build time
Date: Sun, 11 Dec 2022 12:53:05 +0000
Message-ID: <205561.c1345546957@nixpkgs.nixlore.dev>
In-Reply-To: <205561@nixpkgs.nixlore.dev>
References: <205561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205561#issuecomment-1345546957
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aren't we already sort of doing this here? https://github.com/NixOS/nixpkgs/blob/26a411b2cb177f88856dfbd1c85367a7647d4d61/nixos/modules/services/web-servers/nginx/default.nix#L93
