From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: unbreak `nvim-hs-contrib`
Date: Sat, 13 Aug 2022 16:18:31 +0000
Message-ID: <186458.c1214184259@nixpkgs.nixlore.dev>
In-Reply-To: <186458@nixpkgs.nixlore.dev>
References: <186458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186458#issuecomment-1214184259
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good, thanks!

One tip: if you name the PR title and(?) commit message to start with the full package name, ofborg will automatically try to compile it.  In this case the commit message and PR title should be something like `haskellPackages.nvim-hs-contrib: unbreak`
