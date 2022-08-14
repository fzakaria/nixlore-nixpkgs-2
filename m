From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] python310Packages.orjson: disable two tzdata tests
Date: Sun, 14 Aug 2022 07:00:08 +0000
Message-ID: <186572.c1214298401@nixpkgs.nixlore.dev>
In-Reply-To: <186572@nixpkgs.nixlore.dev>
References: <186572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186572#issuecomment-1214298401
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Whoa! This leads to a lot of rebuilds. Given that, I am going to retarget this onto `staging` to unblock builds there.
