From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Python updates 2023-07-18
Date: Sat, 22 Jul 2023 22:51:44 +0000
Message-ID: <244135.c1646686287@nixpkgs.nixlore.dev>
In-Reply-To: <244135@nixpkgs.nixlore.dev>
References: <244135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244135#issuecomment-1646686287
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~When testing on macOS, I found that we need to fix `python310Packages.rpds-py` through https://github.com/NixOS/nixpkgs/pull/244926, because `python310Packages.jsonschema` now requires it.~
