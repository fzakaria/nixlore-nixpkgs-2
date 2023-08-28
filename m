From: "huantianad" <huantianad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webcord: 4.3.0 -> 4.4.0
Date: Mon, 28 Aug 2023 17:29:48 +0000
Message-ID: <249454.c1696074368@nixpkgs.nixlore.dev>
In-Reply-To: <249454@nixpkgs.nixlore.dev>
References: <249454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249454#issuecomment-1696074368
X-GitHub-Login: huantianad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated to electron 26, and also removed darwin from `meta.platforms`, as rn it currently doesn't build on darwin, and I don't have the means to maintain it. If anyone on darwin would like to help out with that, lemme know!
