From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/samba-wsdd: fix starting
Date: Sun, 20 Dec 2020 12:16:13 +0000
Message-ID: <107112.c748600176@nixpkgs.nixlore.dev>
In-Reply-To: <107112@nixpkgs.nixlore.dev>
References: <107112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107112#issuecomment-748600176
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm `nix-build nixos/tests/samba-wsdd.nix` being broken in master currently, and fixed after this PR. Thanks for the PR!
