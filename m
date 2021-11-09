From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-direnv: use nix (2.4) and remove enableFlakes
Date: Tue, 09 Nov 2021 19:40:51 +0000
Message-ID: <145236.c964475556@nixpkgs.nixlore.dev>
In-Reply-To: <145236@nixpkgs.nixlore.dev>
References: <145236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145236#issuecomment-964475556
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe nix shouldn't be baked into this package at all; couldn't it just use the environment's Nix? That would make it easier for users to upgrade their nix to whichever version works best for them, considering that flakes are still in development.

Maybe? @Mic92 probably knows best here.
