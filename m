From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] trilium-desktop: add darwin support
Date: Sun, 15 Jan 2023 17:04:27 +0000
Message-ID: <210772.r1249292839@nixpkgs.nixlore.dev>
In-Reply-To: <210772@nixpkgs.nixlore.dev>
References: <210772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210772#pullrequestreview-1249292839
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Overall, the changes look good to me. I don't have a Mac to test the new package. I have a few suggestions:
- you can add yourself as a maintainer (given that you did a few updates and are adding darwing support now)
- `meta` information is now duplicated, it would be nice to combine these somehow
