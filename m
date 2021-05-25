From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] GIS: random bumps
Date: Tue, 25 May 2021 19:15:38 +0000
Message-ID: <124299.c848193704@nixpkgs.nixlore.dev>
In-Reply-To: <124299@nixpkgs.nixlore.dev>
References: <124299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124299#issuecomment-848193704
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are there other options?

Would it (for now) be easier to keep `proj` as proj 7 and have `proj_8` for packages requiring the newer proj 8? (I guess the latter group is currently limited to only the bumped `qmapshack`, or are there others?)
