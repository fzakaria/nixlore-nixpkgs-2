From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos.tests.latestKernel.login.x86_64-linux fails with Linux 5.8
Date: Wed, 05 Aug 2020 03:17:00 +0000
Message-ID: <94678.c668955615@nixpkgs.nixlore.dev>
In-Reply-To: <94678@nixpkgs.nixlore.dev>
References: <94678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94678#issuecomment-668955615
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe we should revert 3a8cbea in master, and re-revert it in staging again.

I let @FRidh and @vcunat decide about this, they've been doing the staging rounds.
