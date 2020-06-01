From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.cachix: dontCheck
Date: Mon, 01 Jun 2020 00:20:48 +0000
Message-ID: <89272.c636554127@nixpkgs.nixlore.dev>
In-Reply-To: <89272@nixpkgs.nixlore.dev>
References: <89272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89272#issuecomment-636554127
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat How urgent is unblocking the channel?

The easiest thing here might be not to merge this in, but wait until @domenkozar fixes it in cachix upstream, makes a release, and it gets pulled into the haskell package set.

cc @peti about this as well.
