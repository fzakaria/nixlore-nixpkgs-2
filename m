From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.glualint: init at 1.24.3
Date: Wed, 07 Jun 2023 12:54:55 +0000
Message-ID: <233112.c1580760092@nixpkgs.nixlore.dev>
In-Reply-To: <233112@nixpkgs.nixlore.dev>
References: <233112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233112#issuecomment-1580760092
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Hackage pin has just been bumped in the `haskell-updates` branch, so now `haskellPackages.glualint` should be available.  Although it looks like it depends on packages marked broken, so some work may be needed to get it buildable.
