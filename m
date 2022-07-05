From: "catap" <catap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] spidermonkey: update to 102 and fix build under macOS
Date: Tue, 05 Jul 2022 22:09:27 +0000
Message-ID: <179822.c1175551233@nixpkgs.nixlore.dev>
In-Reply-To: <179822@nixpkgs.nixlore.dev>
References: <179822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179822#issuecomment-1175551233
X-GitHub-Login: catap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mweinelt are you sure? I see that firefox 102 has `badPlatforms = lib.platforms.darwin`: https://github.com/NixOS/nixpkgs/blob/be948cdf737fec2f1d69ff721da2c0bd2232bb46/pkgs/applications/networking/browsers/firefox/packages.nix#L43
