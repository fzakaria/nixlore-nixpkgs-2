From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskell: pkgsStatic fixes
Date: Wed, 02 Mar 2022 02:28:21 +0000
Message-ID: <162374.c1056072690@nixpkgs.nixlore.dev>
In-Reply-To: <162374@nixpkgs.nixlore.dev>
References: <162374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162374#issuecomment-1056072690
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe I'm misinterpreting, but it seems that this change allows building Haskell packages from `pkgsStatic.haskellPackages.*` that use Template Haskell?  This seems like quite a large improvement, and would potentially be game-changing for a lot of projects.
