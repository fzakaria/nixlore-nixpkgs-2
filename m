From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] losslesscut-bin: 3.33.1 -> 3.43.0
Date: Sat, 05 Mar 2022 18:56:12 +0000
Message-ID: <161035.r901001285@nixpkgs.nixlore.dev>
In-Reply-To: <161035@nixpkgs.nixlore.dev>
References: <161035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161035#pullrequestreview-901001285
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wamserma apparently upstream [relicensed from MIT to GPL-2.0](https://github.com/mifi/lossless-cut/commit/b9e619b5acbe627e8ea7c1d67214af422d146d1f) since v3.38

Could you update `meta.license` accordingly please?
it should become `licenses.gpl2Only`
