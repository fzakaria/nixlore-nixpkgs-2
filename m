From: "rodrgz" <rodrgz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncdu_2: 2.2.1 -> 2.2.2
Date: Mon, 30 Jan 2023 13:44:07 +0000
Message-ID: <213169.c1408655403@nixpkgs.nixlore.dev>
In-Reply-To: <213169@nixpkgs.nixlore.dev>
References: <213169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213169#issuecomment-1408655403
X-GitHub-Login: rodrgz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ncdu_2? Do we package ncdu_1?

yes.

ncdu is an alias for ncdu_2: 
https://github.com/NixOS/nixpkgs/blob/fcc4a1cbfb62874d2d79745781dfeb4227bfd3b8/pkgs/top-level/aliases.nix#L1010

ncdu_1 exists:
https://github.com/NixOS/nixpkgs/blob/216fbe09999764469066b1ccf05dcff45cf078e7/pkgs/tools/misc/ncdu/1.nix#L5
