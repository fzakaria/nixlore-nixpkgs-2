From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefox-bin/update: fix
Date: Sat, 24 Oct 2020 12:58:50 +0000
Message-ID: <98338.r516275858@nixpkgs.nixlore.dev>
In-Reply-To: <98338@nixpkgs.nixlore.dev>
References: <98338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98338#pullrequestreview-516275858
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Works with `thunderbird-bin`.

`nix-shell maintainers/scripts/update.nix --argstr package pkgs.thunderbird-bin-78`

Reviewed-by: taku0 <taku0@users.noreply.github.com>
