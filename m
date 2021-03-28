From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.github: Loosen version bounds at 0.26
Date: Sun, 28 Mar 2021 01:26:59 +0000
Message-ID: <117853.c808828621@nixpkgs.nixlore.dev>
In-Reply-To: <117853@nixpkgs.nixlore.dev>
References: <117853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117853#issuecomment-808828621
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good, looks like this builds!  Thanks!

> Do you think spago should get a fix on master as well?

If fixes are already in `haskell-updates`, I generally don't directly fix on `master`.

However, I don't necessarily feel strongly about this either way.  If there are some `spago` users that absolutely want `spago` working on `master`, I'm completely fine with fixing it directly on `master`.
