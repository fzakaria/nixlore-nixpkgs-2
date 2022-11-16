From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gsl_1: drop
Date: Wed, 16 Nov 2022 12:32:09 +0000
Message-ID: <201108.r1182482453@nixpkgs.nixlore.dev>
In-Reply-To: <201108@nixpkgs.nixlore.dev>
References: <201108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201108#pullrequestreview-1182482453
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

might want to mention in the commit message that the last reference in nixpkgs was dropped in 699e05b52a4158a45e13b7cb3206b4c047081bf8

since there were recent uses, it probably makes sense to add an entry to `pkgs/top-level/aliases.nix`
