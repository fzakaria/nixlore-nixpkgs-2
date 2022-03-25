From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: configuration-common.nix add imports at top of file
Date: Fri, 25 Mar 2022 00:06:03 +0000
Message-ID: <165668.r921023987@nixpkgs.nixlore.dev>
In-Reply-To: <165668@nixpkgs.nixlore.dev>
References: <165668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165668#pullrequestreview-921023987
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This seems reasonable, and is quite in-line with the existing `with haskellLib;` at the top of the file as well.

Reviewed-by: cdepillabout <cdepillabout@users.noreply.github.com>
