From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] photoprism: add valid passthru test
Date: Sat, 19 Nov 2022 13:13:06 +0000
Message-ID: <201889.c1320883337@nixpkgs.nixlore.dev>
In-Reply-To: <201889@nixpkgs.nixlore.dev>
References: <201889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201889#issuecomment-1320883337
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please use `testers.testVersion`, `testVersion` is an alias of that:

https://github.com/NixOS/nixpkgs/blob/476988ab1096e4d0cd95755df47b65c468b05864/pkgs/top-level/aliases.nix#L1459
