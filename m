From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fmt: 10.1.0 -> 10.1.1
Date: Mon, 18 Sep 2023 14:38:16 +0000
Message-ID: <255646.r1631233096@nixpkgs.nixlore.dev>
In-Reply-To: <255646@nixpkgs.nixlore.dev>
References: <255646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255646#pullrequestreview-1631233096
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Changelog at https://github.com/fmtlib/fmt/releases/tag/10.1.1 looks good.

I built some dependents, e.g. `litecoin` and `giada`, fine with this update (full `nixpkgs-update` fails for me with some download errors for reasons I don't currently have time to investigate).

Merging.

Reviewed-by: nh2 <nh2@users.noreply.github.com>
