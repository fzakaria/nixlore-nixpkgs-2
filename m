From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add {pkgsMusl,pkgsStatic}.stdenv to build on hydra
Date: Thu, 04 Jun 2020 09:11:54 +0000
Message-ID: <89425.c638724293@nixpkgs.nixlore.dev>
In-Reply-To: <89425@nixpkgs.nixlore.dev>
References: <89425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89425#issuecomment-638724293
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've also added `pkgsStatic` and removed both as a blocker for the channel (I really just want Hydra to build these things).

About maintenance I think it's not clear for the most part of channel blockers, but I'd prefer not going into that right here :)
