From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] strongswan: 5.9.7 -> 5.9.8
Date: Wed, 05 Oct 2022 22:11:12 +0000
Message-ID: <194342.c1269033667@nixpkgs.nixlore.dev>
In-Reply-To: <194342@nixpkgs.nixlore.dev>
References: <194342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194342#issuecomment-1269033667
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `# Make sure to also update <nixpkgs/nixos/modules/services/networking/strongswan-swanctl/swanctl-params.nix> when upgrading!`

Only new mention of a new option appears to be `charon.rsa_pss_trailerfield`. Does this need to be added?
