From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] umoria: fix savefile persistence (#178136); refactor and extend
Date: Sun, 19 Jun 2022 10:14:24 +0000
Message-ID: <178141.r1011502002@nixpkgs.nixlore.dev>
In-Reply-To: <178141@nixpkgs.nixlore.dev>
References: <178141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178141#pullrequestreview-1011502002
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Everything looks perfect to me :)

However this is what happens when you add a package without really using it. I usually play `angband` and I noticed that `umoria` was missing so I only tried packaging by myself for this reason, and when I saw that after quitting a game a line appeared in the leaderboard of my next game it was enough.

Reviewed-by: aciceri <aciceri@users.noreply.github.com>
