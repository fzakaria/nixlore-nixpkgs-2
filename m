From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] octant{,-desktop},starboard-octant-plugin: drop
Date: Sun, 01 Oct 2023 00:42:26 +0000
Message-ID: <258061.c1741897111@nixpkgs.nixlore.dev>
In-Reply-To: <258061@nixpkgs.nixlore.dev>
References: <258061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258061#issuecomment-1741897111
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think removing it now before it lands in 23.11 is the best choice. Can someone set `meta.knownVulnerabilities` on release-23.05, please?
