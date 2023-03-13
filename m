From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] docker-buildx: add developer-guy to maintainers list, upgrade docker-buildx to 0.10.4
Date: Mon, 13 Mar 2023 21:00:16 +0000
Message-ID: <221023.r1337929478@nixpkgs.nixlore.dev>
In-Reply-To: <221023@nixpkgs.nixlore.dev>
References: <221023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221023#pullrequestreview-1337929478
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Looks like @r-ryantm failed to update this package :(
See https://r.ryantm.com/log/docker-buildx/2023-03-10.log

I think I know why and will try to patch it in https://github.com/ryantm/nixpkgs-update

Anyhow, thanks for picking this up!

Would be cool if you could split your commit into two, though :)
One for updating, e.g. `docker-buildx: 0.9.1 -> 0.10.4`, and the other to add you as maintainer (e.g. `docker-buildx: add developer-guy as maintainer`)
