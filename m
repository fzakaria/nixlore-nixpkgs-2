From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jna: add macos platforms
Date: Mon, 18 Sep 2023 21:36:20 +0000
Message-ID: <255007.c1724489570@nixpkgs.nixlore.dev>
In-Reply-To: <255007@nixpkgs.nixlore.dev>
References: <255007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255007#issuecomment-1724489570
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't have access to darwin / apple hardware, feel a bit conflicted because here in nixpkgs armv7 was added as a darwin platform but afaik it isn't commonplace.

In principle JNA does have armv7 targets (linux ones at that) so hopefully whoever is using/maintaining darwin-armv7 could fix any issues.
