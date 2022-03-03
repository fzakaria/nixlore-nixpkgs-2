From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskell: pkgsStatic fixes
Date: Thu, 03 Mar 2022 01:55:07 +0000
Message-ID: <162374.r898367749@nixpkgs.nixlore.dev>
In-Reply-To: <162374@nixpkgs.nixlore.dev>
References: <162374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162374#pullrequestreview-898367749
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Aside from the above comment suggestions, this LGTM!

I tried `nix-build -A pkgsStatic.pretty-simple` and it appears to build and run correctly!

Reviewed-by: cdepillabout <cdepillabout@users.noreply.github.com>
