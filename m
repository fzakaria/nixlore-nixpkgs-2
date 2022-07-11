From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Update fcitx5 and its plugins
Date: Mon, 11 Jul 2022 14:26:09 +0000
Message-ID: <180244.r1034436982@nixpkgs.nixlore.dev>
In-Reply-To: <180244@nixpkgs.nixlore.dev>
References: <180244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180244#pullrequestreview-1034436982
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks for your contributions!

Some checks:
- fcitx5-rime can input chinese 
- libime can be built with an tagged release.
- fcitx5-chinese-addons can input chinese

Notes:
We should use the tagged version of libime in the future when a new one is created instead of the unstable one.

CC: @bobby285271

Reviewed-by: Vonfry <Vonfry@users.noreply.github.com>
