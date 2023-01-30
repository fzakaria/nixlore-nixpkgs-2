From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nginx: update recommended gzip settings
Date: Mon, 30 Jan 2023 20:07:14 +0000
Message-ID: <187994.c1409260651@nixpkgs.nixlore.dev>
In-Reply-To: <187994@nixpkgs.nixlore.dev>
References: <187994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187994#issuecomment-1409260651
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I just squash merge this, no need to rebase and again.

Updated relese notes - remove `Increased gzip buffers`.

> I don't think so and I didn't find anything that had any evidence that it would improve performance.

Then `brotli_buffers` parameter should also be removed?
